"""Verify the release layout and exact Git blob contents without extracting files."""

import hashlib
import re
from pathlib import PurePosixPath
import subprocess
import sys
import tarfile


def verify_profile(client):
    """Catch restored upstream defaults and missing Shelter dependencies in CI."""
    code = re.sub(r"--[^\n]*", "", client)
    defaults = re.findall(r"\b(\w+)\s*\.\s*LoadDefault\s*\(", code)
    expected = [
        "Simeon", "FranklinAunt", "StripClub", "CargoShip", "GunrunningBunker",
        "DoomsdayFacility", "CriminalEnterpriseSmeonFix", "MercenariesFixes", "ChopShopCargoShip",
    ]
    if defaults != expected:
        raise ValueError(f"Unexpected ZOMBURG startup defaults: {defaults}")
    for call in ("PillboxHospital.Enable(true)", "AgentsFactory.Ipl.Exterior.Load()",
                 "DrugWarsGarage.Ipl.Exterior.Load()", "DrugWarsGarage.Banner.Hide()",
                 "loadClubExterior(AfterHoursNightclubs.MissionRow)",
                 "loadClubExterior(AfterHoursNightclubs.Strawberry)",
                 "loadClubExterior(AfterHoursNightclubs.Elysian)"):
        if code.count(call) != 1:
            raise ValueError(f"Missing or duplicate world dependency: {call}")
    if re.search(r"\b(?:HeistCarrier|SummerCarrier)\s*\.", code):
        raise ValueError("Carrier startup is disabled for ZOMBURG")


def verify(archive):
    tree = subprocess.check_output(["git", "ls-tree", "-rz", "HEAD"])
    expected = {}
    for record in tree.split(b"\0"):
        if not record:
            continue
        metadata, path = record.split(b"\t", 1)
        mode, kind, blob = metadata.split()
        if kind != b"blob" or mode not in (b"100644", b"100755"):
            raise ValueError(f"Unsupported release entry: {path!r}")
        expected[path.decode("utf-8")] = blob.decode("ascii")

    actual = {}
    with tarfile.open(archive, "r:gz") as package:
        for entry in package:
            path = PurePosixPath(entry.name)
            if path.is_absolute() or ".." in path.parts or path.parts[0] != "bob74_ipl":
                raise ValueError(f"Invalid archive path: {entry.name}")
            if entry.isdir():
                continue
            if not entry.isfile():
                raise ValueError(f"Unsupported archive entry: {entry.name}")
            relative = path.relative_to("bob74_ipl").as_posix()
            if relative in actual:
                raise ValueError(f"Duplicate archive entry: {entry.name}")
            content = package.extractfile(entry).read()
            if relative == "client.lua":
                verify_profile(content.decode("utf-8"))
            header = f"blob {len(content)}\0".encode("ascii")
            actual[relative] = hashlib.sha1(header + content).hexdigest()

    if actual != expected:
        raise ValueError("Archive file list or content differs from checked-out Git revision")
    for required in ("fxmanifest.lua", "client.lua", "lib/common.lua", "dlc_doomsday/facility.lua"):
        if required not in actual:
            raise ValueError(f"Missing runtime file: {required}")
    legacy = {path.removeprefix("stream/") for path in actual if path.startswith("stream/")}
    enhanced = {path.removeprefix("stream_enhanced/") for path in actual if path.startswith("stream_enhanced/")}
    if legacy != enhanced:
        raise ValueError(f"Stream inventories differ: {sorted(legacy ^ enhanced)}")
    sandy = {"lr_cs4_04_0.ybn", "lr_cs4_10_3.ybn"}
    if any(PurePosixPath(path).name.lower() in sandy for path in legacy):
        raise ValueError("Unexpected Sandy Shores collision override")
    required_maps = {"po1_05_4.ybn", "m24_2_garment_factory_1.ybn", "v_int_24.ytyp", "m23_2_mp2023_02_dlc_int_5.ytyp"}
    if not required_maps <= legacy:
        raise ValueError(f"Missing map dependencies: {sorted(required_maps - legacy)}")
    print(f"Verified {len(actual)} files: bob74_ipl/ layout and exact Git blob contents")


if __name__ == "__main__":
    verify(sys.argv[1])
