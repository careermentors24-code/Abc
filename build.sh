set -e
J=/usr/lib/android-sdk/platforms/android-23/android.jar
JB=$(ls -d /usr/lib/jvm/java-17-openjdk-*/bin)
rm -rf build out; mkdir -p build/obj out
/usr/bin/aapt package -f -M AndroidManifest.xml -S res -I $J -F build/u.apk
$JB/javac -nowarn -encoding utf8 -source 7 -target 7 -bootclasspath $J -d build/obj src/*.java
(cd build && dalvik-exchange --dex --output=classes.dex obj && /usr/bin/aapt add u.apk classes.dex)
zipalign -f -p 4 build/u.apk build/z.apk
apksigner sign --ks k.jks --ks-pass pass:android123 --out out/PorarSathi.apk build/z.apk
apksigner verify out/PorarSathi.apk
