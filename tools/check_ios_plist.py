"""Kiểm ios/Runner/Info.plist trước khi build: đọc được, khóa mã hóa chỉ ở cấp gốc, scene manifest đúng cấu trúc."""
import plistlib, sys
sys.stdout.reconfigure(encoding="utf-8")

d = plistlib.load(open("ios/Runner/Info.plist", "rb"))
raw = open("ios/Runner/Info.plist", encoding="utf-8").read()
errs = []
if raw.count("ITSAppUsesNonExemptEncryption") != 1 or "ITSAppUsesNonExemptEncryption" not in d:
    errs.append("ITSAppUsesNonExemptEncryption phải đúng 1 lần, ở cấp gốc")
m = d.get("UIApplicationSceneManifest", {})
if set(m) - {"UIApplicationSupportsMultipleScenes", "UISceneConfigurations"}:
    errs.append(f"UIApplicationSceneManifest có khóa lạ: {set(m)}")
for role, arr in m.get("UISceneConfigurations", {}).items():
    if not (role.startswith("UI") and role.endswith("SessionRole") or role.startswith("UIWindowSceneSessionRole")) or not isinstance(arr, list):
        errs.append(f"UISceneConfigurations/{role} sai kiểu")
    for c in arr if isinstance(arr, list) else []:
        bad = set(c) - {"UISceneClassName", "UISceneConfigurationName", "UISceneDelegateClassName", "UISceneStoryboardFile"}
        if bad:
            errs.append(f"cấu hình scene có khóa lạ: {bad}")
if errs:
    print("\n".join(errs)); sys.exit(1)
print("Info.plist OK")
