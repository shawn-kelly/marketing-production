from faster_whisper import WhisperModel
import sys, math
def ts(s): ms=int((s-int(s))*1000); s=int(s); return f"{s//3600:02}:{(s//60)%60:02}:{s%60:02},{ms:03}"
def write_srt(segs,out):
  with open(out,"w",encoding="utf-8") as f:
    for i,s in enumerate(segs,1):
      f.write(f"{i}\n{ts(s.start)} --> {ts(s.end)}\n{s.text.strip()}\n\n")
if __name__=="__main__":
  if len(sys.argv)<2: print("Usage: python3 transcribe.py input.mp4 [output.srt]"); sys.exit(1)
  inp=sys.argv[1]; out=sys.argv[2] if len(sys.argv)>2 else inp.rsplit('.',1)[0]+'.srt'
  model=WhisperModel("small",device="cpu",compute_type="int8")
  segs,info=model.transcribe(inp,beam_size=5)
  print("Lang:",info.language)
  write_srt(segs,out)
