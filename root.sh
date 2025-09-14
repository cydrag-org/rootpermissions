#!/data/data/com.termux/files/usr/bin/bash
find /system /system/bin /system/xbin /system/sbin /vendor/bin /sbin /bin /usr/bin /data/local/tmp -perm -4000 2>/dev/null
find /system /system/bin /system/xbin /system/sbin /vendor/bin /sbin /bin /usr/bin /data/local/tmp -perm -2000 2>/dev/null
ls -la /system/bin/su /system/xbin/su /su/bin/su /data/adb/magisk/* /data/data/com.topjohnwu.magisk/files/* 2>/dev/null
mount | grep -E "(rw,|remount)" | grep -E "/system|/vendor"
uname -a
getprop ro.build.tags
getprop service.adb.root
id
cat /proc/version 2>/dev/null
find / -name "busybox" -type f 2>/dev/null | xargs -I {} sh -c 'test -x {} && {} --help 2>/dev/null | grep -q "BusyBox" && echo "BUSYBOX: {}"' 2>/dev/null
find / -name "*.so" -o -name "*.apk" -o -name "*.dex" 2>/dev/null | head -10
ls -la /data/data/com.termux/files/home/.ssh/ 2>/dev/null
ls -la /data/misc/keychain/ 2>/dev/null
ls -la /data/system/password.key 2>/dev/null
ls -la /data/system/gesture.key 2>/dev/null
ls -la /data/system/locksettings.db* 2>/dev/null
find / -name "install-recovery.sh" 2>/dev/null
find / -name "init.rc" 2>/dev/null
find / -name "default.prop" 2>/dev/null
find / -name "build.prop" 2>/dev/null | while read f; do grep -E "(ro.secure=0|ro.debuggable=1|ro.kernel.android.checkjni=1)" "$f" 2>/dev/null; done
ps aux | grep -E "(su|magisk|root)" 2>/dev/null
cat /proc/self/cgroup 2>/dev/null | grep -E "(uid|gid)"
echo "END OF SCAN"
