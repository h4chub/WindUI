"""Package a supplied review bundle in the owned fixture, without embedding art.

This is a Studio fixture packager, not an alternative production build system.
The production bundle must still be built with the pinned upstream DarkLua CLI.
"""
from pathlib import Path
import argparse
import json
import re
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[3]
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--base-fixture", type=Path, default=ROOT / "tests/studio/generated/WindUI-HUSS-Wide-Review.rbxlx")
parser.add_argument("--review-bundle", type=Path, required=True)
parser.add_argument("--output", type=Path, default=ROOT / "tests/studio/generated/WindUI-HUSS-Links-Review.rbxlx")
args = parser.parse_args()
tree = ET.parse(args.base_fixture)
scripts = next(item for item in tree.iter("Item") if item.attrib.get("class") == "StarterPlayerScripts")


def child(parent, name):
    return next(item for item in parent.findall("Item") if item.findtext("Properties/string[@name='Name']") == name)


def set_source(parent, name, text):
    try:
        node = child(parent, name)
    except StopIteration:
        node = ET.SubElement(parent, "Item", {"class": "ModuleScript", "referent": "HUSS_LINK_REVIEW_" + name})
        properties = ET.SubElement(node, "Properties")
        ET.SubElement(properties, "string", {"name": "Name"}).text = name
        ET.SubElement(properties, "ProtectedString", {"name": "Source"})
    node.find("Properties/ProtectedString[@name='Source']").text = text


candidate = child(scripts, "Candidate")
set_source(candidate, "Bundle", args.review_bundle.read_text())
components = child(child(child(candidate, "WindUI"), "src"), "components")
for name in ("SidebarBanner", "BannerLinks"):
    path = ROOT / "src/components" / (name + ".lua")

    def convert(match):
        target = (path.parent / match[1]).resolve().relative_to(ROOT.resolve()).with_suffix("")
        expression = 'script:FindFirstAncestor("WindUI")'
        for part in target.parts:
            expression += ":WaitForChild(" + json.dumps(part) + ")"
        return "require(" + expression + ")"

    text = re.sub(r'require\(["\'](\.[^"\']+)["\']\)', convert, path.read_text())
    set_source(components, name, text)
for name, filename in (("HussWideReview", "WideReview.lua"), ("BannerLinkChecks", "BannerLinkChecks.lua")):
    set_source(scripts, name, (Path(__file__).parent / filename).read_text())
for item in tree.iter("Item"):
    if item.findtext("Properties/string[@name='Name']") in ("ColdClient", "ColdServer"):
        assert item.findtext("Properties/bool[@name='Disabled']") == "true", "Cold automation must stay disabled"
args.output.parent.mkdir(parents=True, exist_ok=True)
tree.write(args.output, encoding="utf-8", xml_declaration=True)
print("Packaged owned banner-link fixture:", args.output)
