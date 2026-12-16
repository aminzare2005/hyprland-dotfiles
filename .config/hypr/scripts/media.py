#!/usr/bin/env python3
import html
import json
import subprocess
import sys
import time

MAX_LEN = 26
SCROLL_GAP = "   •   "
SCROLL_INTERVAL = 60.0
STEP_DELAY = 0.14


def get_media():
    try:
        status = subprocess.check_output(
            ["playerctl", "status"], stderr=subprocess.DEVNULL, text=True
        ).strip()
        if status not in ("Playing", "Paused"):
            return None, None
        artist = subprocess.check_output(
            ["playerctl", "metadata", "artist"], stderr=subprocess.DEVNULL, text=True
        ).strip()
        title = subprocess.check_output(
            ["playerctl", "metadata", "title"], stderr=subprocess.DEVNULL, text=True
        ).strip()
        if not title and not artist:
            return None, None
        label = f"{title} - {artist}" if artist and title else (title or artist)
        return status, label
    except Exception:
        return None, None


def emit(text, tooltip="", cls="playing"):
    print(json.dumps({"text": text, "tooltip": tooltip, "class": cls}), flush=True)


def main():
    last_label = ""
    scrolling = False
    offset = 0
    last_scroll_time = 0.0

    while True:
        status, label = get_media()
        if not label:
            if last_label != "":
                last_label = ""
                scrolling = False
                offset = 0
            emit("", "", "empty")
            time.sleep(1.0)
            continue

        now = time.monotonic()
        icon = "󰎈" if status == "Playing" else "󰏤"
        safe_full = html.escape(label)

        if label != last_label:
            last_label = label
            offset = 0
            scrolling = len(label) > MAX_LEN
            last_scroll_time = now

        if len(label) <= MAX_LEN:
            scrolling = False
            emit(f"{icon}  {safe_full}", f"{status}: {safe_full}", status.lower())
            time.sleep(1.0)
            continue

        if not scrolling and (now - last_scroll_time >= SCROLL_INTERVAL):
            scrolling = True
            offset = 0
            last_scroll_time = now

        if scrolling:
            padded = label + SCROLL_GAP
            doubled = padded + padded
            window = doubled[offset : offset + MAX_LEN]
            emit(f"{icon}  {html.escape(window)}", f"{status}: {safe_full}", status.lower())
            offset += 1
            if offset >= len(padded):
                scrolling = False
                offset = 0
                last_scroll_time = time.monotonic()
            time.sleep(STEP_DELAY)
        else:
            static_text = label[: MAX_LEN - 1] + "…"
            emit(f"{icon}  {html.escape(static_text)}", f"{status}: {safe_full}", status.lower())
            time.sleep(1.0)


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        sys.exit(0)
