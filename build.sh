set -e
J=/usr/lib/android-sdk/platforms/android-23/android.jar
javac -source 8 -target 8 -bootclasspath $J -d obj src/com/tycoon/tap/*.java
dalvik-exchange --dex --min-sdk-version=24 --output=bin/classes.dex obj
aapt package -f -M AndroidManifest.xml -S res -A assets -I $J --min-sdk-version 24 --target-sdk-version 34 -F bin/u.apk
(cd bin && aapt add u.apk classes.dex)
zipalign -f 4 bin/u.apk bin/a.apk
[ -f test.keystore ] || keytool -genkeypair -keystore test.keystore -storepass android -keypass android -alias t -keyalg RSA -validity 10000 -dname CN=Test
apksigner sign --ks test.keystore --ks-pass pass:android --out /mnt/user-data/outputs/TapTycoon.apk bin/a.apk
apksigner verify /mnt/user-data/outputs/TapTycoon.apk && echo VERIFIED
