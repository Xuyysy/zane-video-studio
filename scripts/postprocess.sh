#!/usr/bin/env bash
# Thin orchestration only: actual upstream HotClip + OpenMontage + FFmpeg.
set -euo pipefail
repo="$(cd "$(dirname "$0")/.." && pwd)"
render="$(realpath "$1")"
mkdir -p "$2"
out="$(realpath "$2")"
git -C "$repo" submodule update --init upstream/hotclip upstream/OpenMontage
npm install -g pnpm@10
(cd "$repo/upstream/hotclip" && pnpm install --frozen-lockfile)
i=0
while IFS= read -r row; do
  i=$((i+1))
  dir="$out/clip-$(printf '%02d' "$i")"
  mkdir -p "$dir"
  export INPUT_VIDEO="$(jq -r .video_path <<<"$row")"
  export CLIP_TITLE="$(jq -r .title <<<"$row")"
  export CLIP_DIR="$dir"
  test -s "$INPUT_VIDEO"
  export CLIP_DURATION="$(ffprobe -v error -show_entries format=duration -of default=nw=1:nk=1 "$INPUT_VIDEO")"
  (
    cd "$repo/upstream/hotclip"
    HOTCLIP_MCP_NO_AUTOSTART=1 pnpm exec tsx -e '
      import {executeTool} from "./src/mcp/server.ts";
      import {writeFileSync} from "node:fs";
      (async () => {
        const d=process.env.CLIP_DIR!;
        const endSec=Number(process.env.CLIP_DURATION);
        if (!(endSec>0)) throw Error("Invalid duration");
        const result=await executeTool("stitch_segments",{videoPath:process.env.INPUT_VIDEO,segments:[{startSec:0,endSec}],outputPath:d+"/hotclip.mp4",vertical:false,normalizeLoudness:true});
        writeFileSync(d+"/hotclip.json",result);
      })().catch(e=>{console.error(e);process.exit(1)});
    '
  )
  test -s "$dir/hotclip.mp4"
  (
    cd "$repo/upstream/OpenMontage"
    font="$(fc-match -f '%{file}' 'Noto Sans CJK SC')"
    test -f "$font"
    ln -sf "$font" ZaneTitleFont.ttc
    python - <<'PY'
import json,os,subprocess
from pathlib import Path
from tools.video.showcase_card import ShowcaseCard
d=Path(os.environ["CLIP_DIR"])
p=d/"hotclip.mp4"
v=json.loads(subprocess.check_output(["ffprobe","-v","error","-select_streams","v:0","-show_entries","stream=width,height","-of","json",str(p)]))["streams"][0]
title=os.environ["CLIP_TITLE"].strip()[:24] or "精选片段"
result=ShowcaseCard().execute({"input_path":str(p),"output_path":str(d/"montage.mp4"),"title":title,"output_width":v["width"],"output_height":v["height"],"title_font":"ZaneTitleFont.ttc","title_font_size":max(20,int(v["width"]*0.04))})
(d/"openmontage.json").write_text(json.dumps({"success":result.success,"data":result.data,"error":result.error},ensure_ascii=False,default=str),encoding="utf-8")
assert result.success, result.error
assert (d/"montage.mp4").stat().st_size>0
PY
  )
  ffmpeg -nostdin -hide_banner -loglevel error -y -i "$dir/montage.mp4" -map 0:v:0 -map 0:a:0 -c copy -movflags +faststart "$dir/final.mp4"
  ffprobe -v error -show_streams -show_format -of json "$dir/final.mp4" > "$dir/probe.json"
  jq -e '([.streams[].codec_type]|index("video")!=null and index("audio")!=null) and (.format.duration|tonumber>0)' "$dir/probe.json" >/dev/null
  export CLIP_DURATION="$(ffprobe -v error -show_entries format=duration -of default=nw=1:nk=1 "$dir/final.mp4")"
  (
    cd "$repo/upstream/hotclip"
    HOTCLIP_MCP_NO_AUTOSTART=1 pnpm exec tsx -e '
      import {executeTool} from "./src/mcp/server.ts";
      import {writeFileSync} from "node:fs";
      (async () => {
        const d=process.env.CLIP_DIR!;
        const result=await executeTool("export_jianying",{videoPath:d+"/final.mp4",outDir:d+"/jianying",clips:[{title:process.env.CLIP_TITLE,segments:[{startSec:0,endSec:Number(process.env.CLIP_DURATION)}]}],vertical:false});
        writeFileSync(d+"/jianying.json",result);
      })().catch(e=>{console.error(e);process.exit(1)});
    '
  )
  find "$dir/jianying" -name draft_content.json -type f | grep -q .
  ffmpeg -nostdin -hide_banner -loglevel error -y -ss 0.5 -i "$dir/final.mp4" -frames:v 1 "$dir/cover.jpg"
  printf '%s\n' "$CLIP_TITLE" > "$dir/title.txt"
  printf '%s\n' 'Draft refers to final.mp4 on the cloud runner. Relink media in Jianying after import; burned captions are not individually editable.' > "$dir/JIANYING-README.txt"
  sha256sum "$dir/final.mp4" > "$dir/final.sha256"
  rm "$dir/hotclip.mp4" "$dir/montage.mp4"
done < <(jq -c '.outputs[]' "$render")
test "$i" -gt 0
