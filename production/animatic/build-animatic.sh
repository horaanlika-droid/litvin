#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
OUT="$ROOT/production/animatic/LITENERGY_v3_silent-animatic.mp4"
if [[ -z "${FFMPEG:-}" ]]; then
  if command -v ffmpeg >/dev/null 2>&1; then FFMPEG="$(command -v ffmpeg)"
  elif command -v python3 >/dev/null 2>&1 && python3 -c 'import imageio_ffmpeg' >/dev/null 2>&1; then
    FFMPEG="$(python3 -c 'import imageio_ffmpeg; print(imageio_ffmpeg.get_ffmpeg_exe())')"
  else echo 'Set FFMPEG or install ffmpeg/imageio-ffmpeg.' >&2; exit 1; fi
fi
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$(dirname "$OUT")"

# Exact V3.0 durations (sum 75 sec). Still-based, silent visual animatic; no unlicensed or fabricated audio.
FILES=(
  "production/storyboard/01-aircraft-over-clouds.png"
  "production/storyboard/shot-02-freefall.png"
  "production/storyboard/03-parachute-problem.png"
  "production/storyboard/04-eye-reflection.png"
  "production/storyboard/05-present-struggle.png"
  "production/storyboard/06-struggle-suspense.png"
  "production/storyboard/07-extreme-wide-isolation.png"
  "production/storyboard/04-eye-reflection.png"
  "production/storyboard/09-wide-struggle.png"
  "production/storyboard/10-resolve-closeup.png"
  "production/storyboard/11-decision-present.png"
  "production/storyboard/13-canopy-opening.png"
  "production/storyboard/13-blackout.png"
  "production/storyboard/14-safe-descent.png"
  "production/storyboard/15-postlanding-no-product.png"
  "production/storyboard/17-overhead-branded-canopy-post.png"
)
DURATIONS=(4 5 3 3 7 5 6 5 6 5 4 3 2 5 5 7)
# Varied push-in strengths. Blackout stays absolute black for exactly two seconds.
ZOOMS=(0.035 0.075 0.060 0.065 0.070 0.080 0.035 0.055 0.050 0.060 0.070 0.045 0 0.045 0.035 0.055)

for i in "${!FILES[@]}"; do
  src="$ROOT/${FILES[$i]}"
  frames=$((DURATIONS[$i] * 24))
  out=$(printf '%s/shot-%02d.mp4' "$TMP" "$((i+1))")
  if [[ "$i" -eq 12 ]]; then
    # Keep the authored two-second silence card mathematically black, no grain or vignette.
    vf="scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,format=yuv420p"
  else
    zoom="${ZOOMS[$i]}"
    # Slow push with a restrained side-to-side drift; finish with a soft print-film grade and fine grain.
    vf="scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,zoompan=z='1+${zoom}*on/${frames}':x='(iw-iw/zoom)*(0.46+0.08*sin(on/${frames}*PI))':y='(ih-ih/zoom)*(0.48+0.07*sin(on/${frames}*PI))':d=1:s=1080x1920:fps=24,eq=contrast=1.06:saturation=1.06:brightness=-0.005,vignette=PI/5,noise=alls=2:allf=t+u,setsar=1,format=yuv420p"
  fi
  "$FFMPEG" -hide_banner -loglevel error -y \
    -loop 1 -framerate 24 -i "$src" \
    -vf "$vf" -frames:v "$frames" -an -c:v libx264 -preset veryfast -crf 23 -threads 2 -pix_fmt yuv420p -r 24 -movflags +faststart "$out"
done

for i in "${!FILES[@]}"; do printf "file '%s/shot-%02d.mp4'\n" "$TMP" "$((i+1))"; done > "$TMP/concat.txt"
"$FFMPEG" -hide_banner -loglevel error -y -f concat -safe 0 -i "$TMP/concat.txt" -c copy -movflags +faststart "$OUT"
printf 'Wrote %s\n' "$OUT"
