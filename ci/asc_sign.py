"""Tạo chứng chỉ phân phối + profile App Store qua API ASC, cài vào keychain tạm.
Dùng: asc_sign.py setup | cleanup. In ra biến qua GITHUB_ENV."""
import os, sys, time, json, subprocess, base64, urllib.request
import jwt  # PyJWT

KEY_ID = os.environ["ASC_KEY_ID"]; ISSUER = os.environ["ASC_ISSUER_ID"]
P8 = open(os.path.expanduser(f"~/.appstoreconnect/private_keys/AuthKey_{KEY_ID}.p8")).read()
BUNDLE = "com.vhs.scanee"
W = os.environ.get("RUNNER_TEMP", "/tmp")
STATE = os.path.join(W, "asc_state.json")

def token():
    return jwt.encode({"iss": ISSUER, "exp": int(time.time()) + 900, "aud": "appstoreconnect-v1"},
                      P8, algorithm="ES256", headers={"kid": KEY_ID})

def api(method, path, body=None):
    req = urllib.request.Request("https://api.appstoreconnect.apple.com" + path, method=method,
        data=json.dumps(body).encode() if body else None,
        headers={"Authorization": "Bearer " + token(), "Content-Type": "application/json"})
    try:
        with urllib.request.urlopen(req) as r:
            t = r.read(); return json.loads(t) if t else {}
    except urllib.error.HTTPError as e:
        print("API lỗi", e.code, e.read().decode()); raise

def sh(*a, **k): subprocess.run(a, check=True, **k)

def setup():
    sh("openssl", "req", "-new", "-newkey", "rsa:2048", "-nodes", "-keyout", f"{W}/d.key",
       "-out", f"{W}/d.csr", "-subj", "/CN=VHS Distribution/O=VHS")
    csr = open(f"{W}/d.csr").read()
    c = api("POST", "/v1/certificates", {"data": {"type": "certificates", "attributes": {
        "certificateType": "DISTRIBUTION", "csrContent": csr}}})["data"]
    open(f"{W}/d.cer", "wb").write(base64.b64decode(c["attributes"]["certificateContent"]))
    sh("openssl", "x509", "-inform", "der", "-in", f"{W}/d.cer", "-out", f"{W}/d.pem")
    sh("openssl", "pkcs12", "-export", "-legacy", "-inkey", f"{W}/d.key", "-in", f"{W}/d.pem",
       "-out", f"{W}/d.p12", "-passout", "pass:ci")
    kc = f"{W}/ci.keychain-db"
    sh("security", "create-keychain", "-p", "ci", kc)
    sh("security", "set-keychain-settings", "-lut", "7200", kc)
    sh("security", "unlock-keychain", "-p", "ci", kc)
    sh("security", "import", f"{W}/d.p12", "-k", kc, "-P", "ci", "-T", "/usr/bin/codesign", "-A")
    sh("security", "set-key-partition-list", "-S", "apple-tool:,apple:", "-s", "-k", "ci", kc)
    sh("security", "list-keychains", "-d", "user", "-s", kc, "login.keychain-db")
    bid = api("GET", f"/v1/bundleIds?filter[identifier]={BUNDLE}")["data"][0]["id"]
    p = api("POST", "/v1/profiles", {"data": {"type": "profiles",
        "attributes": {"name": f"ci-{int(time.time())}", "profileType": "IOS_APP_STORE"},
        "relationships": {"bundleId": {"data": {"type": "bundleIds", "id": bid}},
                          "certificates": {"data": [{"type": "certificates", "id": c["id"]}]}}}})["data"]
    open(f"{W}/app.mobileprovision", "wb").write(base64.b64decode(p["attributes"]["profileContent"]))
    d = os.path.expanduser("~/Library/MobileDevice/Provisioning Profiles"); os.makedirs(d, exist_ok=True)
    open(f"{d}/{p['attributes']['uuid']}.mobileprovision", "wb").write(base64.b64decode(p["attributes"]["profileContent"]))
    json.dump({"cert": c["id"], "profile": p["id"]}, open(STATE, "w"))
    ident = subprocess.check_output(["security", "find-identity", "-v", "-p", "codesigning", kc]).decode()
    print(ident)
    sha = ident.split()[1]
    with open(os.environ["GITHUB_ENV"], "a") as f:
        f.write(f"SIGN_SHA={sha}\nPROFILE_NAME={p['attributes']['name']}\nPROFILE_UUID={p['attributes']['uuid']}\n")

def cleanup():
    if not os.path.exists(STATE): return
    s = json.load(open(STATE))
    for path in (f"/v1/profiles/{s['profile']}", f"/v1/certificates/{s['cert']}"):
        try: api("DELETE", path)
        except Exception as e: print("bỏ qua", e)

{"setup": setup, "cleanup": cleanup}[sys.argv[1]]()
