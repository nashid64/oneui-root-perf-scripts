su -c '
echo "=== CPU & GPU Governor ==="
cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor /sys/devices/system/cpu/cpu6/cpufreq/scaling_governor /sys/class/kgsl/kgsl-3d0/devfreq/governor
echo "=== Deep Doze ==="
dumpsys deviceidle | grep mDeepEnabled
echo "=== Touch Driver ==="
cat /sys/class/sec/tsp/cmd_result
'
