#!/usr/bin/env python3
"""Generate one image with the Gemini API (Nano Banana) from a prompt file.

Usage:
  gemini_image.py --prompt-file PROMPT.txt --out OUT_BASENAME [--aspect 3:2] [--size 1K] [--model MODEL]

Needs GEMINI_API_KEY (Google AI Studio key, billing enabled: image models have no free tier).
Uses the Interactions API as documented at https://ai.google.dev/gemini-api/docs/image-generation
(checked 2026-12-07). Standard library only.

Exit codes: 0 saved, 2 no key, 3 API error, 4 no image in response (possibly blocked).
"""
from __future__ import annotations

import argparse
import base64
import json
import os
import sys
import urllib.error
import urllib.request

ENDPOINT = "https://generativelanguage.googleapis.com/v1beta/interactions"
DEFAULT_MODEL = "gemini-nano-banana-2.1"


def find_images(node, found):
    """Collect base64 image blocks anywhere in the response."""
    if isinstance(node, dict):
        if node.get("type") == "image" and isinstance(node.get("data"), str):
            found.append(node)
        elif "output_image" in node and isinstance(node["output_image"], dict):
            img = node["output_image"]
            if isinstance(img.get("data"), str):
                found.append(img)
        for value in node.values():
            find_images(value, found)
    elif isinstance(node, list):
        for value in node:
            find_images(value, found)


def ext_for(data: bytes, mime: str | None) -> str:
    if data[:8] == b"\x89PNG\r\n\x1a\n":
        return "png"
    if data[:3] == b"\xff\xd8\xff":
        return "jpg"
    if data[:4] == b"RIFF" and data[8:12] == b"WEBP":
        return "webp"
    if mime and "/" in mime:
        return mime.split("/")[1]
    return "bin"


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--prompt-file", required=True)
    ap.add_argument("--out", required=True, help="output path without extension")
    ap.add_argument("--aspect", default="3:2")
    ap.add_argument("--size", default="1K", choices=["1K", "2K", "4K"])
    ap.add_argument("--model", default=os.environ.get("SHOT_GEMINI_MODEL", DEFAULT_MODEL))
    args = ap.parse_args()

    key = os.environ.get("GEMINI_API_KEY")
    if not key:
        print("NO_KEY: set GEMINI_API_KEY (get one at https://aistudio.google.com/apikey).", file=sys.stderr)
        return 2

    with open(args.prompt_file, encoding="utf-8") as f:
        prompt = f.read().strip()

    body = {
        "model": args.model,
        "input": prompt,
        "response_format": {"type": "image", "aspect_ratio": args.aspect, "image_size": args.size},
    }
    req = urllib.request.Request(
        ENDPOINT,
        data=json.dumps(body).encode("utf-8"),
        headers={"Content-Type": "application/json", "x-goog-api-key": key},
        method="POST",
    )
    try:
        with urllib.request.urlopen(req, timeout=300) as resp:
            raw = resp.read()
    except urllib.error.HTTPError as e:
        print(f"API_ERROR {e.code}: {e.read().decode('utf-8', 'replace')[:2000]}", file=sys.stderr)
        return 3
    except urllib.error.URLError as e:
        print(f"API_ERROR network: {e.reason}", file=sys.stderr)
        return 3

    try:
        payload = json.loads(raw)
    except json.JSONDecodeError:
        print(f"API_ERROR non-JSON response: {raw[:500]!r}", file=sys.stderr)
        return 3

    images: list = []
    find_images(payload, images)
    if not images:
        # Keep the response for debugging; it usually says why (safety block, text-only answer).
        debug_path = args.out + ".response.json"
        with open(debug_path, "w", encoding="utf-8") as f:
            json.dump(payload, f, ensure_ascii=False, indent=2)
        print(f"NO_IMAGE: response saved to {debug_path}", file=sys.stderr)
        return 4

    img = images[0]
    data = base64.b64decode(img["data"])
    path = f"{args.out}.{ext_for(data, img.get('mime_type'))}"
    os.makedirs(os.path.dirname(os.path.abspath(path)), exist_ok=True)
    with open(path, "wb") as f:
        f.write(data)
    print(path)
    return 0


if __name__ == "__main__":
    sys.exit(main())
