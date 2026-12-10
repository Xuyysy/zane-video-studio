"""Thin orchestration of upstream faster-whisper and FFmpeg, no LLM API."""
import hashlib
import json
import math
import subprocess
import sys
from pathlib import Path

def sha256(p):
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for block in iter(lambda: f.read(1024*1024), b""):
            h.update(block)
    return h.hexdigest()

def probe(p):
    return json.loads(subprocess.check_output(["ffprobe","-v","error","-show_format","-show_streams","-of","json",str(p)]))

def stamp(seconds):
    ms = round(seconds * 1000)
    h, ms = divmod(ms, 3600000)
    m, ms = divmod(ms, 60000)
    s, ms = divmod(ms, 1000)
    return f"{h:02}:{m:02}:{s:02},{ms:03}"

def clean(text):
    if not isinstance(text, str) or not text.strip():
        raise ValueError("Missing subtitle text")
    return " ".join(text.split()).replace("<","＜").replace(">","＞")

def main():
    mode, source, request, target = sys.argv[1:]
    source, target = Path(source).resolve(), Path(target).resolve()
    req = json.loads(Path(request).read_text())
    target.mkdir(parents=True, exist_ok=True)
    duration = float(probe(source)["format"]["duration"])
    digest = sha256(source)
    if mode == "prepare":
        from faster_whisper import WhisperModel
        model = WhisperModel("small", device="cpu", compute_type="int8")
        segments, info = model.transcribe(str(source), language="en", vad_filter=True, word_timestamps=True)
        rows = [{"id":i,"start":s.start,"end":s.end,"text":s.text.strip(),"words":[{"start":w.start,"end":w.end,"text":w.word} for w in (s.words or [])]} for i,s in enumerate(segments,1)]
        if not rows:
            raise ValueError("No speech recognized")
        (target/"transcript.json").write_text(json.dumps({"source":req["source"],"source_sha256":digest,"duration":duration,"language":info.language,"segments":rows},ensure_ascii=False,indent=2),encoding="utf-8")
        return
    if mode != "render" or req.get("source_sha256") != digest:
        raise ValueError("Source hash mismatch; prepare again")
    clips = req["clips"]
    if not 1 <= len(clips) <= 3:
        raise ValueError("Require 1-3 clips")
    for i, clip in enumerate(clips,1):
        start,end = float(clip["start"]),float(clip["end"])
        if not (math.isfinite(start) and math.isfinite(end) and 0 <= start < end <= duration and 5 <= end-start <= 180):
            raise ValueError("Invalid clip bounds")
        cues=[]
        last=start
        for row in clip["subtitles"]:
            a,b=float(row["start"]),float(row["end"])
            if not (last <= a < b <= end and a >= start):
                raise ValueError("Invalid or overlapping subtitle cues")
            last=b
            cues.append(f'{len(cues)+1}\n{stamp(a-start)} --> {stamp(b-start)}\n{clean(row["zh"])}\n{clean(row["en"])}\n')
        if not cues:
            raise ValueError("No bilingual subtitles")
        srt=target/f"clip-{i:02}.srt"
        mp4=target/f"clip-{i:02}.mp4"
        srt.write_text("\n".join(cues),encoding="utf-8")
        vf=f"scale=1080:1920:force_original_aspect_ratio=decrease:force_divisible_by=2,pad=1080:1920:(ow-iw)/2:(oh-ih)/2:black,setsar=1,subtitles={srt.name}:force_style='FontName=Noto Sans CJK SC,FontSize=16,MarginV=30,Outline=2'"
        subprocess.run(["ffmpeg","-nostdin","-hide_banner","-loglevel","error","-y","-ss",str(start),"-i",str(source),"-t",str(end-start),"-vf",vf,"-c:v","libx264","-preset","fast","-crf","20","-pix_fmt","yuv420p","-c:a","aac","-movflags","+faststart",str(mp4)],cwd=target,check=True)
        (target/f"clip-{i:02}.probe.json").write_text(json.dumps(probe(mp4),indent=2),encoding="utf-8")

if __name__ == "__main__":
    main()
