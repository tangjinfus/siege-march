"""Project-local output paths and a contained environment for staged APK work."""

import os
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def output_path(value):
    path = Path(value)
    if not path.is_absolute():
        path = ROOT / path
    path = path.resolve()
    try:
        relative = path.relative_to(ROOT)
    except ValueError as exc:
        raise ValueError("Output outside project: " + str(path)) from exc
    if not relative.parts or relative.parts[0] in ("apk", "orig"):
        raise ValueError("Refusing to write original input: " + str(path))
    return path


def stage_environment(stage=1):
    base = output_path(".cache/stage-%d/runtime" % stage)
    dirs = {name: output_path(base / name)
            for name in ("home", "tmp", "appdata", "localappdata", "pip")}
    dirs["android"] = output_path(dirs["home"] / ".android")
    for path in dirs.values():
        path.mkdir(parents=True, exist_ok=True)
    env = dict(os.environ)
    env.update({
        "HOME": str(dirs["home"]), "USERPROFILE": str(dirs["home"]),
        "TEMP": str(dirs["tmp"]), "TMP": str(dirs["tmp"]),
        "TMPDIR": str(dirs["tmp"]), "APPDATA": str(dirs["appdata"]),
        "LOCALAPPDATA": str(dirs["localappdata"]),
        "ANDROID_SDK_HOME": str(dirs["home"]),
        "ANDROID_USER_HOME": str(dirs["android"]),
        "ADB_VENDOR_KEYS": r"C:\Users\SU\.android\adbkey",
        "ADB_SERVER_SOCKET": "tcp:127.0.0.1:5039",
        "ADB": r"D:\install\leidian\LDPlayer4\adb.exe",
        "JAVA_HOME": r"D:\install\jdk17",
        "JAVA_TOOL_OPTIONS": "-Djava.io.tmpdir=%s -Duser.home=%s" % (
            dirs["tmp"], dirs["home"]),
        "PYTHONDONTWRITEBYTECODE": "1", "PYTHONIOENCODING": "utf-8",
        "PIP_CACHE_DIR": str(dirs["pip"]),
        "PIP_DISABLE_PIP_VERSION_CHECK": "1",
        "PYTHONPATH": str(output_path(".tools/python-libs")),
    })
    tool_dirs = [r"D:\install\jdk17\bin",
                 r"D:\install\leidian\LDPlayer4",
                 str(ROOT / ".tools/build-tools/android-14"),
                 r"D:\install\QT\Tools\QtCreator\bin\clang\bin"]
    env["PATH"] = os.pathsep.join(tool_dirs + [env.get("PATH", "")])
    return env
