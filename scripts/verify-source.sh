#!/usr/bin/env bash
# Usage: verify-source.sh FILE [--decode]
# Reports observed stream metadata; no network requests and no input modification.
set -euo pipefail
if [[ $# -lt 1 || $# -gt 2 || ${2:-} != "" && $2 != --decode ]]; then
  echo "Usage: $0 FILE [--decode]" >&2
  exit 64
fi
[[ -f "$1" && -s "$1" ]] || { echo 'Expected a non-empty local media file' >&2; exit 66; }
source=$(realpath -- "$1")
probe=$(ffprobe -v error -show_entries 'stream=index,codec_type,codec_name,width,height:stream_disposition=attached_pic:format=duration,size' -of json "$source")
python3 -c '
import json,sys
d=json.load(sys.stdin)
streams=d.get("streams",[])
v=next((s for s in streams if s.get("codec_type")=="video" and not s.get("disposition",{}).get("attached_pic")),None)
a=next((s for s in streams if s.get("codec_type")=="audio"),None)
if not v or not a or not (float(d.get("format",{}).get("duration",0))>0):
    sys.exit("FAIL: requires non-cover video, audio and positive duration")
width,height=v.get("width",0),v.get("height",0)
if not width or not height:
    sys.exit("FAIL: missing dimensions")
print(json.dumps(d,indent=2))
print("OBSERVED_HD_DIMENSIONS=" + ("yes" if sorted((width,height))[0]>=1080 and sorted((width,height))[1]>=1920 else "no"))
print("Dimensions are not proof of native resolution; verify provenance and visually inspect.")
' <<< "$probe"
if [[ ${2:-} == --decode ]]; then
  ffmpeg -nostdin -hide_banner -v error -xerror -i "$source" -map 0:V:0 -map 0:a:0 -f null -
  echo 'FULL_DECODE=pass (first video and audio streams)'
else
  echo 'FULL_DECODE=not_checked'
fi
sha256sum < "$source" | awk '{print "SHA256=" $1}'
