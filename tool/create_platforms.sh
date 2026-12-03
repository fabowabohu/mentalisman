#!/usr/bin/env bash
# Erzeugt android/ und ios/ und setzt Bundle-ID sowie Anzeigenamen.
# Einmalig nach dem Klonen ausführen (benötigt Flutter-SDK).
set -euo pipefail
cd "$(dirname "$0")/.."

BUNDLE_ID="de.fabowabohu.howtobecomemental"
DISPLAY_NAME="How to become mental"

had_default_test=0
[ -f test/widget_test.dart ] && had_default_test=1

flutter create --org de.fabowabohu --project-name mentalisman \
  --platforms android,ios --no-pub .

# flutter create legt einen Counter-Test an, der zu dieser App nicht passt.
[ "$had_default_test" = 0 ] && rm -f test/widget_test.dart

# Android: applicationId + Label (Kotlin- oder Groovy-DSL)
for f in android/app/build.gradle.kts android/app/build.gradle; do
  if [ -f "$f" ]; then
    sed -i.bak -E "s/applicationId( =)? \"[^\"]+\"/applicationId\1 \"$BUNDLE_ID\"/" "$f"
    rm -f "$f.bak"
  fi
done
sed -i.bak -E "s/android:label=\"[^\"]+\"/android:label=\"$DISPLAY_NAME\"/" \
  android/app/src/main/AndroidManifest.xml && rm -f android/app/src/main/AndroidManifest.xml.bak

# iOS: Bundle-ID (ohne RunnerTests) + Anzeigename
sed -i.bak -E \
  "s/PRODUCT_BUNDLE_IDENTIFIER = de\.fabowabohu\.mentalisman;/PRODUCT_BUNDLE_IDENTIFIER = $BUNDLE_ID;/" \
  ios/Runner.xcodeproj/project.pbxproj && rm -f ios/Runner.xcodeproj/project.pbxproj.bak
if [ -x /usr/libexec/PlistBuddy ]; then
  /usr/libexec/PlistBuddy -c "Set :CFBundleDisplayName $DISPLAY_NAME" ios/Runner/Info.plist
else
  sed -i.bak -E "/<key>CFBundleDisplayName<\/key>/{n;s#<string>.*</string>#<string>$DISPLAY_NAME</string>#;}" ios/Runner/Info.plist
  rm -f ios/Runner/Info.plist.bak
fi

echo "Fertig: $BUNDLE_ID / \"$DISPLAY_NAME\""
grep -rn "applicationId" android/app/build.gradle* || true
grep -n "PRODUCT_BUNDLE_IDENTIFIER" ios/Runner.xcodeproj/project.pbxproj | sort -u || true
