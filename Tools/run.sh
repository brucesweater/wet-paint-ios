#!/bin/zsh
# Sync the gallery from the web project, build, install and launch on a simulator, printing only errors.
#   Tools/run.sh                 → iPhone 17 Pro
#   SIM=<udid> Tools/run.sh      → another simulator (xcrun simctl list devices)
set -e
cd "${0:A:h}/.."
SIM=${SIM:-27341D37-4C46-4BBB-AD73-9D9D34C3B7A3}
DD=${DD:-/tmp/wetpaint-dd}
Tools/sync-web.sh
xcodebuild -project WetPaint.xcodeproj -scheme WetPaint -destination "platform=iOS Simulator,id=$SIM" \
  -derivedDataPath "$DD" build 2>&1 | grep -E "error:|warning: .*\.swift|BUILD (SUCCEEDED|FAILED)" | sort -u | head -30
xcrun simctl boot "$SIM" 2>/dev/null || true
xcrun simctl install "$SIM" "$DD/Build/Products/Debug-iphonesimulator/WetPaint.app"
xcrun simctl launch --terminate-running-process "$SIM" com.brucegao.wetpaint "$@" >/dev/null
echo "launched"
