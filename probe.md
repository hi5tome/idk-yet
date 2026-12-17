# Probe 49937325243
## Machine
ProductName:		macOS
ProductVersion:		27.0.1
BuildVersion:		26A434
cpu: Apple M1 (Virtual), 3 cores
memory: 7 GB
/Applications/Xcode_27.0.0.app
/Applications/Xcode_27.0.app
/Applications/Xcode_27.1.0.app
/Applications/Xcode_27.1.app
/Applications/Xcode_27.2.0.app
/Applications/Xcode_27.2.app
/Applications/Xcode_27.app
/Applications/Xcode.app
## Disk before
Filesystem        Size    Used   Avail Capacity iused ifree %iused  Mounted on
/dev/disk2s1s1   190Gi    13Gi    45Gi    22%    484k  475M    0%   /
/dev/disk2s5     190Gi   120Gi    45Gi    73%    1.4M  475M    0%   /System/Volumes/Data
## Xcode
using: /Applications/Xcode_27.2.0.app
Xcode 27.2
Build version 27B52
	iOS 27.2                      	-sdk iphoneos27.2
	macOS 27.2                    	-sdk macosx27.2
	macOS 27.2                    	-sdk macosx27.2
## Clear space
keep: /Applications/Xcode_27.2.app
remove /Applications/Xcode_27.1.app
remove /Applications/Xcode_27.app
took 122 s
Filesystem        Size    Used   Avail Capacity iused ifree %iused  Mounted on
/dev/disk2s1s1   190Gi    13Gi   136Gi     9%    484k  1.4G    0%   /
/dev/disk2s5     190Gi    29Gi   136Gi    18%    684k  1.4G    0%   /System/Volumes/Data
## Tools
[32m==>[0m [1mInstalling [32mglslang[39m[0m
[34m==>[0m [1mPouring glslang--16.6.0.arm64_golden_gate.bottle.tar.gz[0m
🍺  /opt/homebrew/Cellar/glslang/16.6.0: 36 files, 3.2MB
Python 3.15.2
engine at 44d46a07dabf00689d91e9f21962e43e1255e18f

[notice] A new release of pip is available: 26.2.2 -> 26.3.1
[notice] To update, run: /Users/runner/work/idk-yet/idk-yet/venv/bin/python3.15 -m pip install --upgrade pip
took 109 s
## Engine
usage: build_ipa_from_nsp.py [-h] [-k KEYS] [--aoc-dir DIR]
                             [--title-id TITLE_ID]
                             [--expect-title-id EXPECT_TITLE_ID] [-p PACKAGE]
dm/tools/nx_extract_bin/nx_extract: Mach-O universal binary with 2 architectures: [x86_64:Mach-O 64-bit executable x86_64] [arm64]
dm/tools/nx_extract_bin/nx_extract (for architecture x86_64):	Mach-O 64-bit executable x86_64
dm/tools/nx_extract_bin/nx_extract (for architecture arm64):	Mach-O 64-bit executable arm64
bench.tsv
game.tsv
patches.py
pso_manifest.tsv.gz
README.md
smoke.tsv
usage.tsv
validated.tsv
## Disk at end
Filesystem      Size    Used   Avail Capacity iused ifree %iused  Mounted on
/dev/disk2s5   190Gi    30Gi   136Gi    18%    704k  1.4G    0%   /System/Volumes/Data
## Step results
machine=success xcode=success clear=success tools=success engine=success
