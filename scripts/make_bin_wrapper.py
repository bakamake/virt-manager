#!/usr/bin/env python3

import argparse

parser = argparse.ArgumentParser()
parser.add_argument("sharepath")
parser.add_argument("pkgname")
parser.add_argument("filename")

args = parser.parse_args()

print(
    f"""#!/usr/bin/env python3

import os
import sys
from pathlib import Path
prefix = Path(__file__).resolve().parent.parent
os.environ["VIRT_MANAGER_PREFIX"] = str(prefix)
os.environ["GSETTINGS_SCHEMA_DIR"] = str(prefix / "share" / "glib-2.0" / "schemas")
sys.path.insert(0, str(prefix / "share" / "virt-manager"))
from {args.pkgname} import {args.filename}

{args.filename}.runcli()"""
)
