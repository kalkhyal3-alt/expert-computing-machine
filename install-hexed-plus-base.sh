./adb shell am force-stop com.samsung.android.themestore
./adb shell am start -a "android.intent.action.VIEW" -d "themestore://MainPage" > /dev/null 2>&1
./adb shell echo "Installing ..."
./adb shell pm uninstall project.vivid.hexed.plus > /dev/null 2>&1
./adb shell cp /sdcard/.anaconda/hplus_base.apk /data/local/tmp/hplus_base.apk
./adb shell pm install /data/local/tmp/hplus_base.apk
./adb shell rm /data/local/tmp/hplus_base.apk
./adb shell am start -a "android.intent.action.VIEW" -d "themestore://MyTheme" > /dev/null 2>&1
./adb shell echo "Check if HEXED+ theme is visible on your ThemeStore. If not, re-run this command"
