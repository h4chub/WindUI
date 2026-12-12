"""Add the local HUSS banner/gradient comparison, without embedding any artwork."""
from pathlib import Path
import argparse
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[3]
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--base-fixture", type=Path, default=ROOT / "tests/studio/generated/WindUI-HUSS-Review.rbxlx")
parser.add_argument("--output", type=Path, default=ROOT / "tests/studio/generated/WindUI-HUSS-Wide-Review.rbxlx")
args = parser.parse_args()
tree = ET.parse(args.base_fixture)
scripts = next(item for item in tree.iter("Item") if item.attrib.get("class") == "StarterPlayerScripts")
for name, filename in (("HussGradient", "Gradient.lua"), ("HussWideReview", "WideReview.lua")):
    assert not any(item.findtext("Properties/string[@name='Name']") == name for item in scripts.findall("Item")), name
    item = ET.SubElement(scripts, "Item", {"class": "ModuleScript", "referent": "HUSS_WIDE_REVIEW_" + name})
    properties = ET.SubElement(item, "Properties")
    ET.SubElement(properties, "string", {"name": "Name"}).text = name
    ET.SubElement(properties, "ProtectedString", {"name": "Source"}).text = (Path(__file__).parent / filename).read_text()
for item in tree.iter("Item"):
    if item.findtext("Properties/string[@name='Name']") in ("ColdClient", "ColdServer"):
        assert item.findtext("Properties/bool[@name='Disabled']") == "true"
args.output.parent.mkdir(parents=True, exist_ok=True)
tree.write(args.output, encoding="utf-8", xml_declaration=True)
print("Built owned wide/gradient fixture:", args.output)
