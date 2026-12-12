"""Add the optional HUSS consumer preset to the existing owned review fixture.

No artwork is read, embedded or uploaded. Production source/builds are unchanged.
First generate the standard fixture with tests/studio/build_review.py if absent.
"""
from pathlib import Path
import argparse
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[3]
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--base-fixture", type=Path, default=ROOT / "tests/studio/generated/WindUI-Studio-Review.rbxlx")
parser.add_argument("--output", type=Path, default=ROOT / "tests/studio/generated/WindUI-HUSS-Review.rbxlx")
args = parser.parse_args()
tree = ET.parse(args.base_fixture)
scripts = next(item for item in tree.iter("Item") if item.attrib.get("class") == "StarterPlayerScripts")
for name, filename in (("HussTheme", "Theme.lua"), ("HussReview", "Review.lua")):
    assert not any(item.findtext("Properties/string[@name='Name']") == name for item in scripts.findall("Item")), name
    item = ET.SubElement(scripts, "Item", {"class": "ModuleScript", "referent": "HUSS_REVIEW_" + name})
    properties = ET.SubElement(item, "Properties")
    ET.SubElement(properties, "string", {"name": "Name"}).text = name
    ET.SubElement(properties, "ProtectedString", {"name": "Source"}).text = (Path(__file__).parent / filename).read_text()
for item in tree.iter("Item"):
    if item.findtext("Properties/string[@name='Name']") in ("ColdClient", "ColdServer"):
        assert item.findtext("Properties/bool[@name='Disabled']") == "true", "Cold automation must stay disabled"
args.output.parent.mkdir(parents=True, exist_ok=True)
tree.write(args.output, encoding="utf-8", xml_declaration=True)
print("Built owned HUSS fixture:", args.output)
