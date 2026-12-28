"""Opaque ZIP members must not be decompressed while rebuilding an APK."""

import io
import sys
import unittest
import zipfile
from pathlib import Path
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "tools"))
from build_apk import raw_zip_repack


class StreamingBuffer(io.BytesIO):
    def seek(self, *args):
        raise io.UnsupportedOperation("streaming writer")


class RawRepackTests(unittest.TestCase):
    def exercise(self, streaming):
        source = StreamingBuffer() if streaming else io.BytesIO()
        opaque = bytes(range(256)) * 32
        with zipfile.ZipFile(source, "w", compression=zipfile.ZIP_DEFLATED) as writer:
            writer.comment = b"retained archive comment"
            writer.writestr("assets/opaque-resource.bin", opaque)
            writer.writestr("lib/arm64-v8a/native.so", b"old native")
            writer.writestr("META-INF/MANIFEST.MF", b"old signature")
            writer.writestr("META-INF/library.version", b"retain metadata")
        target = io.BytesIO()
        replacement = b"new native instructions" * 200
        with patch.object(zipfile.ZipFile, "read", side_effect=AssertionError("Unexpected member decompression")):
            count, skipped, replaced = raw_zip_repack(source.getvalue(),
                {"lib/arm64-v8a/native.so": replacement}, target)
        self.assertEqual((count, skipped), (3, 1))
        self.assertEqual(replaced, {"lib/arm64-v8a/native.so"})
        with zipfile.ZipFile(io.BytesIO(target.getvalue())) as result:
            self.assertEqual(result.read("assets/opaque-resource.bin"), opaque)
            self.assertEqual(result.read("lib/arm64-v8a/native.so"), replacement)
            self.assertEqual(result.read("META-INF/library.version"), b"retain metadata")
            self.assertEqual(result.comment, b"retained archive comment")
            self.assertIsNone(result.testzip())

    def test_seekable_archive(self):
        self.exercise(False)

    def test_data_descriptor_archive(self):
        self.exercise(True)


if __name__ == "__main__":
    unittest.main(verbosity=2)
