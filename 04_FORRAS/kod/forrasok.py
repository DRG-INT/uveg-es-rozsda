"""Forrásjegyzék. Kulcs → leírás. Csak az marad benne, amire a szöveg hivatkozik (a linter ellenőrzi)."""


def d(cim, ut):
    """A Tauri v2 hivatalos leírásának egy lapja."""
    pont = "" if cim.endswith("?") else "."
    return f"Tauri v2, leírás: *{cim}{pont}* https://v2.tauri.app/{ut}/"


def b(cim, kelt, ut):
    """A Tauri csapatának közleménye."""
    return f"Tauri, közlemény: *{cim}.* {kelt} https://v2.tauri.app/blog/{ut}/"


def g(cim, kelt, az, tar="tauri"):
    """Biztonsági közlemény a GitHubon."""
    return f"Tauri, biztonsági közlemény: *{cim}.* {kelt} https://github.com/tauri-apps/{tar}/security/advisories/{az}"


F = {
    # a hivatalos leírás
    "ablakdoc": d("Window Customization", "learn/window-customization"),
    "alairasmac": d("macOS Code Signing", "distribute/sign/macos"),
    "alairaswin": d("Windows Code Signing", "distribute/sign/windows"),
    "allapotdoc": d("State Management", "develop/state-management"),
    "atallas": d("Upgrade from Tauri 1.0", "start/migrate/from-tauri-1"),
    "biztonsag": d("Security", "security"),
    "bovitmenyek": d("Plugin Development", "develop/plugins"),
    "cspdoc": d("Content Security Policy (CSP)", "security/csp"),
    "deeplinkdoc": d("Deep Linking", "plugin/deep-linking"),
    "elofeltetel": d("Prerequisites", "start/prerequisites"),
    "esemenydoc": d("Calling the Frontend from Rust", "develop/calling-frontend"),
    "felepites": d("Tauri Architecture", "concept/architecture"),
    "folyamat": d("Process Model", "concept/process-model"),
    "frissito": d("Updater", "plugin/updater"),
    "hatokor": d("Command Scopes", "security/scope"),
    "httpdoc": d("HTTP Client", "plugin/http-client"),
    "jogositvany": d("Capabilities", "security/capabilities"),
    "kezdolap": d("What is Tauri?", "start"),
    "konfig": d("Configuration Files", "develop/configuration-files"),
    "konfigref": d("Configuration", "reference/config"),
    "linux": d("AppImage", "distribute/appimage"),
    "linuxgrafika": d("Linux Graphics", "develop/debug/linux-graphics"),
    "macbundle": d("macOS Application Bundle", "distribute/macos-application-bundle"),
    "menudoc": d("Window Menu", "learn/window-menu"),
    "meretdoc": d("App Size", "concept/size"),
    "play": d("Google Play", "distribute/google-play"),
    "tesztdoc": d("WebDriver", "develop/tests/webdriver"),
    "vedjegy": d("Trademark Guidelines", "about/trademark"),
    "webnezet": d("Webview Versions", "reference/webview-versions"),
    "wininstall": d("Windows Installer", "distribute/windows-installer"),
    "v3": "Tauri v3 (alfa), leírás: *Upgrade to Tauri 3.0 Alpha* és *Chromium Embedded Framework.* https://v3.tauri.app/start/migrate/from-tauri-2/",
    # közlemények, történet
    "blog10": b("Tauri 1.0 Release", "2022. június 19.", "tauri-1-0"),
    "blog20": b("Tauri 2.0 Stable Release", "2024. október 2.", "tauri-20"),
    "blog212": b("Announcing Tauri 2.12", "2026. szeptember 26.", "tauri-2.12"),
    "blog213": b("Announcing Tauri 2.13", "2026. december 7.", "tauri-2.13"),
    "rcblog": b("Tauri 2.0 Release Candidate", "2024. augusztus 1.", "tauri-2-0-0-release-candidate"),
    "program": b("Tauri Programme Turns 1 and Board Elections", "2022. július 12.", "tauri-programme-turns-1-and-board-elections"),
    "verso": b("Experimental Tauri Verso Integration", "2025. március 17.", "tauri-verso-integration"),
    "versotar": "Verso: a lezárt tár ismertetője. https://github.com/versotile-org/verso",
    "batbadbut": b("Rust Security Advisory CVE-2024-24576", "2024. április 10.", "cve-2024-24576"),
    "crabnebula": "CrabNebula: *A New Star Forge Emerges.* https://dev.to/crabnebula/crabnebula-a-new-star-forge-emerges-1b14",
    "nevado": "Tauri: *Branding and Rebranding.* 2019. szeptember 14. https://dev.to/tauri/branding-and-rebranding-1mmo",
    "readme": "Tauri: a bemutatkozó lap (`README.md`) változatai, 2019-2022. https://github.com/tauri-apps/tauri/commits/dev/README.md",
    "leirastar": "Tauri: a hivatalos leírás tára, nyelvenként egy mappával. https://github.com/tauri-apps/tauri-docs",
    "valtozasok": "Tauri: a `tauri` csomag változásnaplója (CHANGELOG). https://github.com/tauri-apps/tauri/blob/dev/crates/tauri/CHANGELOG.md",
    "rustnev": "Thompson, C.: How Rust went from a side project to the world’s most-loved programming language. *MIT Technology Review*, 2023. február 14. https://www.technologyreview.com/2023/02/14/1067869/rust-worlds-fastest-growing-programming-language/",
    "webview2": "Microsoft Edge: *WebView2 general availability.* 2020. október 19. https://blogs.windows.com/msedgedev/2020/10/19/edge-webview2-general-availability/",
    "crates": "crates.io: a `tauri` csomag kiadásai, a feltöltés napjával. https://crates.io/crates/tauri/versions",
    "electron10": "Electron: *10 years of Electron.* https://electronjs.org/blog/10-years-of-electron",
    "nwjs": "Zhao, Ch.: *The Evolution of Electron.* NodeFest, 2016. https://speakerdeck.com/zcbenz/evolution-of-electron-nodefest-2016",
    "cordova": "Apache Cordova: *Goodbye PhoneGap.* 2020. augusztus 14. https://cordova.apache.org/announcements/2020/08/14/goodbye-phonegap.html",
    "hta": "Microsoft: *Introduction to HTML Applications (HTAs).* https://learn.microsoft.com/en-us/previous-versions//ms536471(v=vs.85)",
    # forráskód
    "forrasablak": "Tauri 2.13.1, forráskód: `crates/tauri/src/webview/webview_window.rs`, a `WebviewWindowBuilder` leírása. https://github.com/tauri-apps/tauri",
    "forrassetup": "Tauri 2.13.1, forráskód: `crates/tauri/src/app.rs`, a `setup` függvény. https://github.com/tauri-apps/tauri",
    # biztonsági közlemények és vizsgálatok
    "ghsaglob": g("The Filesystem Scope Glob Pattern is too Permissive", "2022. december 22.", "GHSA-6mv3-wm7j-h4w5"),
    "ghsaujra": g("Regression on Filesystem Scope Checks for Dotfiles on Linux and macOS", "2023. június 21.", "GHSA-wmff-grcw-jcfm"),
    "ghsaredirect": g("Open Redirect Possibly Exposes IPC to External Sites", "2023. május 3.", "GHSA-4wm2-cwcf-wwvp"),
    "ghsavite": g("Updater Private Keys Possibly Leaked via Vite Environment Variables", "2023. október 19.", "GHSA-2rcp-jvr4-r259"),
    "ghsaiframe": g("iFrames Bypass Origin Checks for Tauri API Access Control", "2024. május 23.", "GHSA-57fm-592m-34r7"),
    "ghsaopen": g("Improper Scope Validation in the open Endpoint of tauri-plugin-shell", "2025. április 2.", "GHSA-c9pr-q8gx-3mgp", "plugins-workspace"),
    "ghsaorigin": g("Origin Confusion Allows Remote Pages to Invoke Local-Only IPC Commands", "2026. május 6.", "GHSA-7gmj-67g7-phm9"),
    "ghsafs": g("Improper Default FS Permission Hardening", "2026. augusztus 31.", "GHSA-9g54-6x48-9vpw", "plugins-workspace"),
    "ghsacsatorna": g("Improper Tauri IPC Access Control for Fetch Command", "2026. szeptember 26.", "GHSA-w28w-mhc8-qvjv"),
    "ros24": "Radically Open Security: *Penetration Test Report. Tauri v2.* Amszterdam, 2024. https://github.com/tauri-apps/tauri/tree/dev/audits",
    "bishopfox": "Bishop Fox: *Beyond Electron. Attacking Alternative Desktop Application Frameworks.* https://bishopfox.com/blog/beyond-electron-attacking-alternative-desktop-application-frameworks",
    "tjactions": "CISA: *Supply Chain Compromise of Third-Party tj-actions/changed-files.* 2025. március 18. https://www.cisa.gov/news-events/alerts/2025/03/18/supply-chain-compromise-third-party-github-action-cve-2025-30066",
    # tanulmányok
    "saltzer": "Saltzer, J. H. – Schroeder, M. D.: The Protection of Information in Computer Systems. *Proceedings of the IEEE*, 63 (1975) 9, 1278-1308. doi 10.1109/proc.1975.9939",
    "thompson": "Thompson, K.: Reflections on Trusting Trust. *Communications of the ACM*, 27 (1984) 8, 761-763. doi 10.1145/358198.358210",
    "miller": "Miller, R. B.: Response Time in Man-Computer Conversational Transactions. *AFIPS Fall Joint Computer Conference*, 1968, 267-277. doi 10.1145/1476589.1476628",
    "nielsen": "Nielsen, J.: *Response Times. The 3 Important Limits.* Nielsen Norman Group. https://www.nngroup.com/articles/response-times-3-important-limits/",
    "cspdead": "Weichselbaum, L. – Spagnuolo, M. – Lekies, S. – Janc, A.: CSP Is Dead, Long Live CSP! On the Insecurity of Whitelists and the Future of Content Security Policy. *ACM CCS*, 2016, 1376-1387. doi 10.1145/2976749.2978363",
    "tukor": "Cappos, J. – Samuel, J. – Baker, S. – Hartman, J. H.: A Look in the Mirror. Attacks on Package Managers. *ACM CCS*, 2008, 565-574. doi 10.1145/1455770.1455841",
    "tuf": "Samuel, J. – Mathewson, N. – Cappos, J. – Dingledine, R.: Survivable Key Compromise in Software Update Systems. *ACM CCS*, 2010, 61-72. doi 10.1145/1866307.1866315",
    "ed25519": "Bernstein, D. J. – Duif, N. – Lange, T. – Schwabe, P. – Yang, B.-Y.: High-Speed High-Security Signatures. *Journal of Cryptographic Engineering*, 2 (2012) 2, 77-89. doi 10.1007/s13389-012-0027-1",
    "ohm": "Ohm, M. – Plate, H. – Sykosch, A. – Meier, M.: Backstabber’s Knife Collection. A Review of Open Source Software Supply Chain Attacks. *DIMVA*, 2020, 23-43. doi 10.1007/978-3-030-52683-2_2",
    # szabványok, gyártók
    "rfc7396": "Hoffman, P. – Snell, J.: *JSON Merge Patch.* RFC 7396, 2014. október. https://www.rfc-editor.org/rfc/rfc7396",
    "bcd": "Mozilla: *Browser Compatibility Data.* https://github.com/mdn/browser-compat-data",
    "webkitnem": "WebKit: *Tracking Prevention in WebKit.* https://webkit.org/tracking-prevention/",
    "gatekeeper": "Apple: *Updates to runtime protection in macOS Sequoia.* 2024. augusztus 6. https://developer.apple.com/news/?id=saqachfa",
    "csc31": "CA/Browser Forum: *Ballot CSC-31. Maximum Validity Reduction.* 2025. november 17. https://cabforum.org/2025/11/17/ballot-csc-31-maximum-validity-reduction",
    "artifact": "Microsoft: *Quickstart. Set up Artifact Signing.* https://learn.microsoft.com/en-us/azure/artifact-signing/quickstart",
}

AJANLOTT = [
    "Nichols, C. – Klabnik, S. és mtsai: *The Rust Programming Language.* A nyelv ingyenes, hivatalos tankönyve. Az első tíz fejezete elég ahhoz, hogy a Cédula magját olvasni tudd. https://doc.rust-lang.org/book/",
    "Card, S. K. – Robertson, G. G. – Mackinlay, J. D.: The Information Visualizer, an Information Workspace. *ACM CHI*, 1991, 181-186. doi 10.1145/108844.108874. A három válaszidő-határ, amelyre a harmincadik fejezet épül.",
    "Dennis, J. B. – Van Horn, E. C.: Programming Semantics for Multiprogrammed Computations. *Communications of the ACM*, 9 (1966) 3, 143-155. doi 10.1145/365230.365252. Itt szerepel először a capability szó abban az értelemben, ahogyan a Tauri használja.",
    "Reis, Ch. – Barth, A. – Pizano, C.: Browser Security. Lessons from Google Chrome. *Communications of the ACM*, 52 (2009) 8, 45-49. doi 10.1145/1536616.1536634. Miért külön folyamat a lap.",
    "Xu, H. és mtsai: Memory-Safety Challenge Considered Solved? An In-Depth Study with All Rust CVEs. *ACM TOSEM*, 31 (2022) 1. doi 10.1145/3466642. Mit véd meg a Rust, és mit nem.",
    "Georgiev, M. – Jana, S. – Shmatikov, V.: Breaking and Fixing Origin-Based Access Control in Hybrid Web/Mobile Application Frameworks. *NDSS*, 2014. doi 10.14722/ndss.2014.23323. Ugyanaz a hiba tíz évvel korábban, telefonon.",
    "Luhmann, N.: Kommunikation mit Zettelkästen. *Öffentliche Meinung und sozialer Wandel*, 1981, 222-228. doi 10.1007/978-3-322-87749-9_19. Aki a Cédula után az igazi cédulákról is olvasna.",
]

# az ábrákhoz használt nyilvános adatok: melyik ábra, mi, honnan
ADATOK = [
    [
        "első előzék: a Bika csillagképe",
        "csillagok helye, fényessége, színe, távolsága",
        "Bright Star Catalogue, 5. kiadás (Hoffleit és Warren, 1991); Hipparcos-katalógus (ESA, 1997). Nyilvános kutatási adat.",
    ],
    ["hátsó előzék és a 22. fejezet összetétel-ábrája", "a Cédula gépi kódja csomagonként", "saját mérés, cargo-bloat 0.12.1"],
    ["kiadások és közlemények (2., 15. fejezet)", "a kiadások napja, a közlemények napja és súlya", "crates.io, GitHub Security Advisories. Nyilvános adat."],
    ["bővítmények (27. fejezet)", "melyik rendszeren mit tud", "a hivatalos bővítmények adatlapja, tauri-apps/plugins-workspace, MIT vagy Apache 2.0"],
    ["sebesség, méret, memória, szálak", "a könyv mérései", "saját mérés, F függelék"],
]
