"""A forráskatalógus webhelyeinek egyszeri ellenőrzése: él-e, és mit felel. Egyetlen kérés helyenként."""

import json
import os
import ssl
import urllib.error
import urllib.request
from concurrent.futures import ThreadPoolExecutor

ITT = os.path.dirname(os.path.abspath(__file__))
L = """browser.dataspace.copernicus.eu earthexplorer.usgs.gov worldview.earthdata.nasa.gov firms.modaps.eosdis.nasa.gov
livingatlas.arcgis.com/wayback www.openstreetmap.org overpass-turbo.eu www.mapillary.com www.suncalc.org www.peakfinder.com
www.geonames.org www.naturalearthdata.com mapy.com www.marinetraffic.com www.vesselfinder.com globalfishingwatch.org gisis.imo.org
globe.adsbexchange.com adsb.lol opensky-network.org opencorporates.com e-justice.europa.eu find-and-update.company-information.service.gov.uk
www.sec.gov/edgar search.gleif.org ted.europa.eu www.opensanctions.org www.sanctionsmap.eu offshoreleaks.icij.org aleph.occrp.org
crt.sh lookup.icann.org stat.ripe.net urlscan.io web.archive.org archive.ph perma.cc tineye.com commons.wikimedia.org www.wikidata.org
exiftool.org www.invid-project.eu contentcredentials.org promedmail.org www.who.int/emergencies/disease-outbreak-news reliefweb.int data.humdata.org
acleddata.com www.gdeltproject.org ourworldindata.org data.europa.eu ec.europa.eu/eurostat data.worldbank.org eur-lex.europa.eu
www.europol.europa.eu/stopchildabuse www.bellingcat.com gijn.org www.first.org/tlp www.ogimet.com www.wunderground.com/history www.earthquake.usgs.gov
earthquake.usgs.gov www.emsc-csem.org www.lightningmaps.org zoom.earth www.fortepan.hu www.fentrol.hu parlament.hu www.e-cegjegyzek.hu e-beszamolo.im.gov.hu
ekr.gov.hu www.ksh.hu www.met.hu odp.met.hu www.hydroinfo.hu www.nava.hu webarchivum.oszk.hu www.kozadat.hu eakta.birosag.hu web.okir.hu
www.naih.hu mnl.gov.hu www.osaarchivum.org magyarkozlony.hu k-monitor.hu kimittud.hu maps.arcanum.com adt.arcanum.com maps.hungaricana.hu net.jogtar.hu
www.valasztas.hu www.allamkincstar.gov.hu nemzetiarchivum.hu www.kozbeszerzes.hu njt.hu epa.oszk.hu www.sztnh.gov.hu""".split()


def kerd(c):
    u = "https://" + c
    k = urllib.request.Request(u, headers={"User-Agent": "research-client/1.0", "Accept": "text/html,*/*"})
    try:
        with urllib.request.urlopen(k, timeout=25, context=ssl.create_default_context()) as v:
            return c, v.status, v.geturl()
    except urllib.error.HTTPError as e:
        return c, e.code, ""
    except (urllib.error.URLError, OSError) as e:
        return c, 0, str(getattr(e, "reason", e))[:80]


if __name__ == "__main__":
    with ThreadPoolExecutor(6) as p:
        R = list(p.map(kerd, L))
    with open(ITT + "/../../05_KUTATAS/adat/katalogus.json", "w", encoding="utf-8") as f:
        json.dump(R, f, ensure_ascii=False, indent=1)
    for c, s, u in R:
        if s != 200 or c.split("/")[0].replace("www.", "") not in u:
            print(s, c, u)
    print(len(R), sum(r[1] == 200 for r in R))
