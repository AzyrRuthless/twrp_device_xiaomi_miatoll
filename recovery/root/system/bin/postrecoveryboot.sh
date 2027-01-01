#!/system/bin/sh
# Sync Qualcomm RTC offset early during TWRP startup.
if [ -x /system/bin/qcom-time-fix.sh ]; then
    /system/bin/qcom-time-fix.sh || true
fi
exit 0
