# Builds Petalya for the phone (Android arm64). Usage: bash build.sh
cd /d/projectes/phone-server/builds/petalya || exit 1
export NEXT_TELEMETRY_DISABLED=1
rm -rf .next; npx.cmd next build > ../petalya-build.log 2>&1 || { tail -40 ../petalya-build.log; exit 1; }
S=.next/standalone; [ -f $S/server.js ] || exit 1
mkdir -p $S/public; cp -r public/. $S/public/
mkdir -p $S/.next/static; cp -r .next/static/. $S/.next/static/
T=../wasm/node_modules; mkdir -p $S/node_modules/@img
cp -r $T/@img/sharp-wasm32 $S/node_modules/@img/; cp -rn $T/@emnapi $T/tslib $S/node_modules/; rm -rf $S/node_modules/@img/sharp-win32*
rm -rf $S/data $S/.env
echo BUILD OK
