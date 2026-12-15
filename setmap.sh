#!/bin/bash
# 시험용: USB에 든 조교 지도(.yaml + .pgm)를 maps/에 복사하고 config.sh의 MAP을 바꿈
# 사용: LIMO 바깥 터미널(wego@ubuntu)에서  ~/roboracer-limo/setmap.sh
#       (USB가 여러 개 꽂혀 있거나 못 찾으면) ~/roboracer-limo/setmap.sh /media/wego/USB이름
WS="$(cd "$(dirname "$0")" && pwd)/ws_limo_humble"
SRC="${1:-/media/$USER}"
Y=$(find "$SRC" -maxdepth 3 -name "*.yaml" 2>/dev/null | head -1)
[ -z "$Y" ] && { echo "[setmap] $SRC 에서 .yaml을 못 찾음. USB 경로를 직접 넣어 주세요: ls /media/$USER"; exit 1; }
D=$(dirname "$Y")
P=$(basename "$(awk '/^image:/{print $2}' "$Y" | tr -d '"'"'")")
[ -f "$D/$P" ] || { echo "[setmap] yaml이 가리키는 그림 파일($P)이 $D 에 없음"; exit 1; }
cp "$Y" "$D/$P" "$WS/maps/"
sed -i "s#^image:.*#image: $P#" "$WS/maps/$(basename "$Y")"   # 그림 경로를 같은 폴더 기준으로
sed -i "s#^MAP=[^ ]*#MAP=maps/$(basename "$Y")#" "$WS/config.sh"
echo "[setmap] 복사: $(basename "$Y"), $(basename "$P")  →  maps/"
grep "^MAP=" "$WS/config.sh"
