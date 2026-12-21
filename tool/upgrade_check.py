#!/usr/bin/env python3
"""Install v1, change state, install v2 over it, and report what survived.

Everything here talks to a running emulator through adb. The app is not
debuggable, so state is read from the screen (uiautomator) rather than from its
private storage: what a person would see is what gets checked.
"""
import re
import subprocess
import sys
import time

PKG = "com.example.subha"


def adb(*args, check=False):
    result = subprocess.run(["adb", *args], capture_output=True, text=True)
    if check and result.returncode != 0:
        print(f"adb {' '.join(args)} failed: {result.stderr.strip()}")
        sys.exit(1)
    return result.stdout


def dump():
    adb("shell", "uiautomator", "dump", "/sdcard/ui.xml")
    return adb("shell", "cat", "/sdcard/ui.xml")


def nodes(xml):
    out = []
    for element in re.findall(r"<node[^>]*>", xml):
        text = re.search(r'text="([^"]*)"', element)
        bounds = re.search(r'bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"', element)
        if bounds:
            x1, y1, x2, y2 = map(int, bounds.groups())
            out.append({
                "text": text.group(1) if text else "",
                "center": ((x1 + x2) // 2, (y1 + y2) // 2),
            })
    return out


def texts(xml):
    return [n["text"] for n in nodes(xml) if n["text"].strip()]


def tap(needle, xml):
    for node in nodes(xml):
        if needle in node["text"]:
            x, y = node["center"]
            adb("shell", "input", "tap", str(x), str(y))
            return True
    return False


def launch(activity):
    adb("shell", "am", "start", "-W", "-n", f"{PKG}/{activity}")
    time.sleep(3)


def count_on_screen(xml):
    for text in texts(xml):
        if re.fullmatch(r"\d+", text.strip()):
            return text.strip()
    return "?"


def main():
    v1, v2 = sys.argv[1], sys.argv[2]

    print("== install v1 ==")
    print(adb("install", "-r", v1).strip())
    launch(".MainActivity")

    first = dump()
    print("BEFORE texts:", " | ".join(texts(first)))

    print("== tap the counter 7 times ==")
    for _ in range(7):
        if not tap("اضغط", first):
            print("counter button not found by text, tapping the middle of the screen")
            adb("shell", "input", "tap", "160", "560")
        time.sleep(0.4)
    time.sleep(1)

    after_taps = dump()
    print("AFTER_TAPS texts:", " | ".join(texts(after_taps)))
    count_before = count_on_screen(after_taps)
    print("COUNT_BEFORE=", count_before)

    print("== change one setting ==")
    launch(".SettingsActivity")
    settings_before = dump()
    print("SETTINGS_BEFORE texts:", " | ".join(texts(settings_before)))
    toggled = None
    for candidate in ("الوضع", "الليل", "الصوت", "الاهتزاز", "الحفظ"):
        if tap(candidate, settings_before):
            toggled = candidate
            break
    time.sleep(1.5)
    settings_after = dump()
    print("SETTINGS_AFTER_TAP texts:", " | ".join(texts(settings_after)))
    print("TOGGLED_MATCH=", toggled)

    print("== install v2 over v1, no uninstall ==")
    install = adb("install", "-r", v2).strip()
    print("INSTALL_OVER:", install)
    print("INSTALL_OVER_OK=", "Success" in install)

    print("== relaunch and read the state back ==")
    adb("shell", "am", "force-stop", PKG)
    time.sleep(1)
    launch(".MainActivity")
    after_upgrade = dump()
    print("AFTER_UPGRADE texts:", " | ".join(texts(after_upgrade)))
    count_after = count_on_screen(after_upgrade)
    print("COUNT_AFTER=", count_after)
    print("COUNT_SURVIVED=", count_before == count_after and count_before != "0")

    launch(".SettingsActivity")
    settings_upgraded = dump()
    print("SETTINGS_AFTER_UPGRADE texts:", " | ".join(texts(settings_upgraded)))

    print("== installed version ==")
    print(adb("shell", "dumpsys", "package", PKG, "|", "grep", "-E", "versionCode|versionName").strip())


if __name__ == "__main__":
    main()
