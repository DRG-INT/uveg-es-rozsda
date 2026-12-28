"""Szakirodalmi adatok ellenőrzése a Crossref és az Europe PMC felületén."""

import json
import os
import subprocess
import urllib.parse
from pathlib import Path

KI = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../05_KUTATAS/web/tudomany")
KERD = [
    "Saltzer Schroeder The protection of information in computer systems Proceedings of the IEEE 1975",
    "Dennis Van Horn Programming semantics for multiprogrammed computations Communications of the ACM 1966",
    "Lampson Protection ACM SIGOPS Operating Systems Review 1974",
    "Thompson Reflections on trusting trust Communications of the ACM 1984",
    "Weichselbaum CSP is dead long live CSP on the insecurity of whitelists CCS 2016",
    "Stamm Sterne Markham Reining in the web with content security policy WWW 2010",
    "Barth Jackson Reis The security architecture of the Chromium browser 2008",
    "Reis Moshchuk Oskov Site isolation process separation for web sites within the browser USENIX 2019",
    "Miller Response time in man-computer conversational transactions 1968 AFIPS",
    "Card Robertson Mackinlay The information visualizer an information workspace CHI 1991",
    "Matsakis Klock The Rust language ACM SIGAda 2014",
    "Jung Jourdan Krebbers Dreyer RustBelt securing the foundations of the Rust programming language POPL 2018",
    "Xu Memory-safety challenge considered solved an in-depth study with all Rust CVEs TOSEM 2021",
    "Qin Understanding memory and thread safety practices and issues in real-world Rust programs PLDI 2020",
    "Szekeres SoK eternal war in memory IEEE Symposium on Security and Privacy 2013",
    "Luo Attacks on WebView in the Android system ACSAC 2011",
    "Georgiev Jana Shmatikov Breaking and fixing origin-based access control in hybrid web mobile application frameworks NDSS 2014",
    "Jin Code injection attacks on HTML5-based mobile apps CCS 2014",
    "Staicu Synode understanding and automatically preventing injection attacks on Node.js NDSS 2018",
    "Xiao Abusing hidden properties to attack the Node.js ecosystem USENIX Security 2021",
    "Jin Li Zou Defects4J Electron desktop application security study DesktopGuard cross-context vulnerabilities",
    "Ohm Backstabber's knife collection a review of open source software supply chain attacks DIMVA 2020",
    "Samuel Survivable key compromise in software update systems CCS 2010 The Update Framework",
    "Bellissimo Secure software updates disappointments and new challenges HotSec 2006",
    "Bernstein High-speed high-security signatures Ed25519 Journal of Cryptographic Engineering 2012",
    "Luhmann Kommunikation mit Zettelkästen 1981",
    "Berners-Lee World-Wide Web the information universe 1992",
    "Hoare Null references the billion dollar mistake",
    "Malavolta Assessing the impact of service workers on the energy efficiency of progressive web apps 2017",
    "Nielsen Response times three important limits usability engineering 1993",
]


def curl(u):
    c = ["curl", "-sL", "--max-time", "45", "-A", "research-client/1.0"]
    if os.environ.get("PROXY"):
        c += ["-x", os.environ["PROXY"], "--cacert", os.environ["CA"]]
    return subprocess.run([*c, u], capture_output=True, check=False).stdout


os.makedirs(KI, exist_ok=True)
ki = []
for k in KERD:
    q = urllib.parse.quote(k)
    try:
        t = json.loads(curl(f"https://api.crossref.org/works?rows=2&select=DOI,title,author,issued,container-title,volume,issue,page,publisher&query.bibliographic={q}"))["message"]["items"]
    except (json.JSONDecodeError, KeyError):
        t = []
    print("Q", k[:60])
    for x in t:
        a = ", ".join(z.get("family", "?") for z in x.get("author", [])[:4])
        print(
            "   ",
            a,
            x["issued"]["date-parts"][0][0],
            "|",
            x.get("title", [""])[0][:120],
            "|",
            (x.get("container-title") or [x.get("publisher")])[0],
            x.get("volume"),
            x.get("issue"),
            x.get("page"),
            x["DOI"],
        )
        if x.get("DOI", "").startswith(("10.1126", "10.1038", "10.1073", "10.1371")) and x is t[0]:
            try:
                e = json.loads(curl(f"https://www.ebi.ac.uk/europepmc/webservices/rest/search?format=json&resultType=core&query=DOI:{x['DOI']}"))["resultList"]["result"]
                x["abstract"] = e[0].get("abstractText") if e else None
            except (json.JSONDecodeError, KeyError, IndexError):
                pass
    ki.append({"kerdes": k, "talalat": t})
Path(os.path.join(KI, "crossref.json")).write_text(json.dumps(ki, ensure_ascii=False, indent=1), encoding="utf-8")
