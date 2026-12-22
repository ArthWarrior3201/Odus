import io
from pathlib import Path
import tempfile
import time
import unittest
from unittest.mock import patch

import odus


class ChristmasUpdate(unittest.TestCase):
    def test_presets(self):
        rates = []
        for preset in odus.PRESETS.values():
            request = odus.parse([preset.name, "download-file", "https://example.org/item"])
            self.assertTrue(request.opts["file_only"])
            rates.append((request.preset.network_mib, request.preset.disk_mib))
        self.assertEqual(rates, [(2, 4), (6, 12), (20, 40), (80, 160)])

    def test_transfer_duration(self):
        for network, minimum in ((True, 0.22), (False, 0.09)):
            data = b"x" * (512 * 1024)
            out = io.BytesIO()
            start = time.monotonic()
            odus.transfer(io.BytesIO(data), out, odus.parse([]), network=network)
            self.assertGreaterEqual(time.monotonic() - start, minimum)
            self.assertEqual(out.getvalue(), data)

    def test_direct_and_media(self):
        with patch.object(odus, "http_download", return_value=("file", 0, 0)) as download:
            odus.main(["ufa", "download-file", "https://example.org/get?id=5", "--dry-run"])
            download.assert_called_once()
        with patch.object(odus, "tool_path", return_value=None), patch.object(
            odus, "desktop_prompt", return_value=False
        ) as prompt, patch.object(odus, "run") as run:
            self.assertEqual(odus.main(["ufa", "download-file", "https://youtu.be/test", "--yes"]), 1)
            prompt.assert_called_once()
            run.assert_not_called()
        with patch.object(odus, "find_tool", return_value="yt-dlp"), patch.object(
            odus, "tool_path", return_value="yt-dlp"
        ), patch.object(odus, "run", return_value=0) as run:
            odus.main(["fast", "download-file", "https://music.youtube.com/watch?v=x", "-n"])
            self.assertIn(str(6 * 1024 * 1024), run.call_args.args[1])

    def test_otk_requires_explicit_approval(self):
        with tempfile.TemporaryDirectory() as folder, patch.object(odus, "CONFIG_DIR", folder), patch.object(
            odus, "OS_NAME", "linux"
        ), patch.object(odus, "desktop_prompt", side_effect=[False, True]):
            argv = ["ufa", "install", "otk", "--yes"]
            self.assertEqual(odus.main(argv), 1)
            self.assertFalse(odus.otk_path().exists())
            self.assertEqual(odus.main(argv), 0)
            self.assertTrue(odus.otk_path().is_file())
            self.assertEqual(odus.main(["otk", "help"]), 0)

