#!/usr/bin/env python3
"""Verify tablet APK identity and bounded USB process/crash logs, never images."""

import argparse
import hashlib
import json
import re
import subprocess
import time
from pathlib import Path

from project_paths import ROOT, output_path, stage_environment

SERIAL = "HA1F1T81"
PACKAGE = "com.easytech.fortresshd"
ACTIVITY = PACKAGE + "/.FortressActivity"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("install", "launch", "check", "status", "log"))
    parser.add_argument("--stage", type=int, choices=range(1, 7), default=1)
    parser.add_argument("--apk")
    parser.add_argument("--manifest")
    parser.add_argument("--evidence")
    parser.add_argument("--seconds", type=int, default=300)
    args = parser.parse_args()
    if not 30 <= args.seconds <= 600:
        parser.error("seconds must be between 30 and 600")
    active = subprocess.run(["git", "--no-optional-locks", "rev-parse", "--show-toplevel"],
                            cwd=ROOT, capture_output=True, text=True, timeout=10)
    if active.returncode or Path(active.stdout.strip()).resolve() != ROOT:
        raise RuntimeError("Active Git root does not match this tool")
    evidence = output_path(args.evidence or ".cache/stage-%d/acceptance" % args.stage)
    apk = output_path(args.apk or "dist/fortress-stage-%d.apk" % args.stage)
    manifest = output_path(args.manifest or ".cache/stage-%d/acceptance/build.json" % args.stage)
    names = ("signature.txt", "preflight.json", "install.txt", "usb-check.json",
             "usb-crash.txt", "usb-main.txt", "usb-events.txt", "device-status.json")
    outputs = {name: output_path(evidence / name) for name in names}
    runtime = output_path(".cache/stage-%d/runtime" % args.stage)
    for path in [evidence, *outputs.values(), *[output_path(runtime / name) for name in
                 ("home", "home/.android", "tmp", "appdata", "localappdata", "pip")]]:
        print("PRECHECK", path, flush=True)
    env = stage_environment(args.stage)
    env["ANDROID_ADB_SERVER_PORT"] = "5039"
    evidence.mkdir(parents=True, exist_ok=True)
    adb = [env["ADB"], "-P", "5039", "-s", SERIAL]

    def save(name, value):
        if isinstance(value, bytes):
            outputs[name].write_bytes(value)
        else:
            outputs[name].write_text(json.dumps(value, indent=2), encoding="utf-8")

    def run(argv, timeout=30, optional=False):
        result = subprocess.run(adb + argv, cwd=ROOT, env=env, capture_output=True,
                                timeout=timeout)
        if result.returncode and not optional:
            raise RuntimeError("USB command failed: " + " ".join(argv[:3]) + ": " +
                               result.stderr.decode("utf-8", "replace").strip())
        return result.stdout

    def shell(argv, optional=False):
        return run(["shell", *argv], optional=optional).decode("utf-8", "replace").strip()

    def identity():
        paths = [line[8:] for line in shell(["pm", "path", PACKAGE]).splitlines()
                 if line.startswith("package:")]
        if len(paths) != 1:
            raise RuntimeError("Expected one installed base APK")
        return hashlib.sha256(run(["exec-out", "cat", paths[0]], 90)).hexdigest()

    def status():
        data = shell(["dumpsys", "package", PACKAGE])
        return {"serial": SERIAL, "package": PACKAGE,
                "pid": shell(["pidof", PACKAGE], optional=True),
                "package_info": [line.strip() for line in data.splitlines() if any(
                    key in line for key in ("versionName", "versionCode", "lastUpdateTime",
                                             "primaryCpuAbi"))]}

    if args.action == "status":
        result = status()
        save("device-status.json", result)
        print(json.dumps(result), flush=True)
        print("RESULT=status_recorded")
        return

    if args.action == "log":
        pid = shell(["pidof", PACKAGE], optional=True).split()
        if not pid:
            raise RuntimeError("Game process is not alive")
        data = run(["logcat", "-d", "--pid=" + pid[0], "-v", "threadtime", "-t", "1500"])
        save("usb-main.txt", data)
        fatal = bool(re.search(r"FATAL EXCEPTION|Fatal signal|ANR in|uncaughtException",
                               data.decode("utf-8", "replace")))
        print("TARGET_FATAL_DETECTED=" + str(fatal))
        if fatal:
            raise RuntimeError("Target fatal log detected")
        print("RESULT=logs_recorded")
        return

    record = json.loads(manifest.read_text(encoding="utf-8"))
    if apk != output_path(record["apk"]):
        raise RuntimeError("APK path does not match build manifest")
    digest = hashlib.sha256(apk.read_bytes()).hexdigest()
    if digest != record["apk_sha256"]:
        raise RuntimeError("Built APK identity changed")
    java = Path(env["JAVA_HOME"]) / "bin/java.exe"
    signature = subprocess.run([str(java), "-XX:-UsePerfData", "-jar", str(output_path(
        ".tools/build-tools/android-14/lib/apksigner.jar")), "verify", "--verbose",
        "--print-certs", str(apk)], cwd=ROOT, env=env, capture_output=True, timeout=45)
    save("signature.txt", signature.stdout + signature.stderr)
    if signature.returncode:
        raise RuntimeError("APK signature verification failed")
    installed = identity()
    if args.action == "install" and installed != digest:
        receipt = run(["install", "-r", str(apk)], 180)
        save("install.txt", receipt)
        if b"Success" not in receipt:
            raise RuntimeError("Replacement installation not confirmed")
        installed = identity()
    if installed != digest:
        raise RuntimeError("Installed APK does not match tested build")
    print("INSTALLED_SHA256=" + installed, flush=True)
    before = status()
    save("preflight.json", before)
    if not any("arm64-v8a" in line for line in before["package_info"]):
        raise RuntimeError("Package manager did not select the supported ARM64 ABI")
    epoch = int(shell(["date", "+%s"]))
    shell(["am", "force-stop", PACKAGE])
    launch = shell(["am", "start", "-n", ACTIVITY])
    if re.search(r"Error:|Exception", launch):
        raise RuntimeError("Game cold launch failed")
    started = time.monotonic()
    samples = []
    first_pid = ""
    while True:
        current = shell(["pidof", PACKAGE], optional=True)
        activity = shell(["dumpsys", "activity", "activities"])
        sample = {"host_epoch": time.time(), "elapsed_seconds": time.monotonic() - started,
                  "pid": current, "activity": [line.strip() for line in activity.splitlines()
                   if "mResumedActivity" in line or "topResumedActivity" in line]}
        samples.append(sample)
        print("USB_SAMPLE=" + json.dumps(sample), flush=True)
        if not first_pid:
            first_pid = current
        if not current or current != first_pid:
            break
        remaining = args.seconds - (time.monotonic() - started)
        if remaining <= 0:
            break
        time.sleep(min(15, remaining))
    since = str(epoch) + ".000"
    crash = run(["logcat", "-b", "crash", "-d", "-v", "threadtime", "-T", since])
    events = run(["logcat", "-b", "events", "-d", "-v", "threadtime", "-T", since,
                  "am_crash:I", "am_anr:I", "*:S"])
    main_log = run(["logcat", "-d", "-v", "threadtime", "--pid=" + (first_pid or "0"),
                    "-t", "1500"])
    save("usb-crash.txt", crash)
    save("usb-events.txt", events)
    save("usb-main.txt", main_log)
    target_crash = (PACKAGE.encode() in crash or PACKAGE.encode() in events or bool(re.search(
        rb"FATAL EXCEPTION|Fatal signal|ANR in|uncaughtException", main_log)))
    elapsed = time.monotonic() - started
    stable = bool(first_pid) and all(s["pid"] == first_pid for s in samples) and (
        elapsed >= args.seconds and not target_crash)
    report = {"host_epoch": time.time(), "serial": SERIAL, "package": PACKAGE,
              "artifact": {"file": str(apk.relative_to(ROOT)), "bytes": apk.stat().st_size,
                           "sha256": digest, "native_sha256": record["native_sha256"]},
              "installed": {"sha256": installed, "matches": installed == digest},
              "launch": launch, "requested_seconds": args.seconds, "observed_seconds": elapsed,
              "pid_unchanged": all(s["pid"] == first_pid for s in samples),
              "target_crash_detected": target_crash, "stable": stable, "samples": samples,
              "visual_acceptance": "Pending user; no images, captures, OCR or blind UI input.",
              "scope": "Cold-launch process survival only, not battle or freeze validation."}
    save("usb-check.json", report)
    print("USB_STABLE=" + str(stable), flush=True)
    if not stable:
        raise RuntimeError("Bounded USB process/crash check did not pass")
    print("RESULT=success")


if __name__ == "__main__":
    try:
        main()
    except (RuntimeError, OSError, ValueError, subprocess.TimeoutExpired) as error:
        print(str(error), flush=True)
        print("RESULT=unavailable", flush=True)
        raise SystemExit(2)
