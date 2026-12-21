#!/usr/bin/env python3
"""Install v1, change state, install v2 over it, and report what survived.

The app is not debuggable, so everything is read from the screen through
uiautomator: what a person would see is what gets checked.
"""
import re
import subprocess
import sys
import time

PKG = "com.example.subha"


def adb(*args):
    return subprocess.run(["adb", *args], capture_output=True, text=True).stdout


def dump():
    adb("shell", "uiautomator", "dump", "/sdcard/ui.xml")
    return adb("shell", "cat", "/sdcard/ui.xml")


def nodes(xml):
    out = []
    for element in re.findall(r"<node[^>]*>", xml):
        def attr(name):
            match = re.search(name + r'="([^"]*)"', element)
            return match.group(1) if match else ""
        bounds = re.search(r'bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"', element)
        if bounds:
            x1, y1, x2, y2 = map(int, bounds.groups())
            out.append({
                "text": attr("text"),
                "id": attr("resource-id"),
                "desc": attr("content-desc"),
                "center": ((x1 + x2) // 2, (y1 + y2) // 2),
            })
    return out


def texts(xml):
    return [n["text"] for n in nodes(xml) if n["text"].strip()]


def tap_id(xml, suffix):
    for node in nodes(xml):
        if node["id"].endswith(suffix):
            x, y = node["center"]
            adb("shell", "input", "tap", str(x), str(y))
            return True
    return False


def text_of_id(xml, suffix):
    for node in nodes(xml):
        if node["id"].endswith(suffix):
            return node["text"]
    return None


def tap_text(xml, needle):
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


def looks_like_settings(xml):
    ids = [n["id"] for n in nodes(xml)]
    if any(i.endswith("btnDark") or i.endswith("btnTheme") or i.endswith("btnSound") for i in ids):
        return True
    joined = " ".join(texts(xml))
    return "الإعدادات" in joined or "الوضع" in joined


def open_settings():
    main = dump()
    if tap_id(main, "btnSettings"):
        time.sleep(2)
        candidate = dump()
        if looks_like_settings(candidate):
            return candidate

    for target_id in ("ring", "textCrescent", "textDhikr", "root"):
        for node in nodes(main):
            if node["id"].endswith(target_id):
                x, y = node["center"]
                adb("shell", "input", "swipe", str(x), str(y), str(x), str(y), "900")
                time.sleep(2)
                candidate = dump()
                print(f"LONG_PRESS {target_id} ->", " | ".join(texts(candidate))[:160])
                if looks_like_settings(candidate):
                    print("SETTINGS_OPENED_BY_LONG_PRESS=", target_id)
                    return candidate
                adb("shell", "input", "keyevent", "4")
                time.sleep(1)
                main = dump()

    adb("shell", "input", "keyevent", "82")
    time.sleep(2)
    menu = dump()
    print("MENU texts:", " | ".join(texts(menu)))
    for candidate_text in ("الإعدادات", "اعدادات", "إعدادات", "الإحصاء", "الاحصائيات"):
        if tap_text(menu, candidate_text):
            time.sleep(2)
            return dump()
    print("settings not reachable from the main screen")
    return None


def main():
    v1, v2 = sys.argv[1], sys.argv[2]

    print("== install v1 ==")
    print(adb("install", "-r", v1).strip())
    launch(".MainActivity")

    first = dump()
    print("BEFORE texts:", " | ".join(texts(first)))
    print("BEFORE ids:", [n["id"].split("/")[-1] for n in nodes(first) if n["id"]])

    print("== tap the counter 7 times ==")
    for _ in range(7):
        if not tap_text(first, "اضغط"):
            adb("shell", "input", "tap", "160", "560")
        time.sleep(0.4)
    time.sleep(1)
    after_taps = dump()
    print("AFTER_TAPS texts:", " | ".join(texts(after_taps)))
    count_before = count_on_screen(after_taps)
    print("COUNT_BEFORE=", count_before)

    print("== change one setting ==")
    settings_before = open_settings()
    setting_id = None
    setting_before = None
    setting_after = None
    if settings_before:
        print("SETTINGS texts:", " | ".join(texts(settings_before)))
        print("SETTINGS ids:", [n["id"].split("/")[-1] for n in nodes(settings_before) if n["id"]])
        for candidate in ("btnDark", "btnTheme", "btnSound", "btnHaptics"):
            value = text_of_id(settings_before, candidate)
            if value is not None:
                setting_id = candidate
                setting_before = value
                break
        if setting_id:
            tap_id(settings_before, setting_id)
            time.sleep(1.5)
            settings_after = dump()
            setting_after = text_of_id(settings_after, setting_id)
            print("SETTING_ID=", setting_id)
            print("SETTING_BEFORE=", setting_before)
            print("SETTING_AFTER_TAP=", setting_after)
        else:
            print("no toggle found by id")

    print("== install v2 over v1, no uninstall ==")
    install = adb("install", "-r", v2).strip()
    print("INSTALL_OVER:", install.replace("\n", " "))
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

    settings_upgraded = open_settings()
    if settings_upgraded and setting_id:
        print("SETTING_AFTER_UPGRADE=", text_of_id(settings_upgraded, setting_id))
        print("SETTING_SURVIVED=", text_of_id(settings_upgraded, setting_id) == setting_after)


if __name__ == "__main__":
    main()
