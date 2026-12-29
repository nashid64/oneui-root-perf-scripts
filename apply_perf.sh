su -c '
for cpu in /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor; do
    echo "performance" > "$cpu"
done
echo "performance" > /sys/class/kgsl/kgsl-3d0/devfreq/governor
dumpsys deviceidle disable deep
echo "set_game_mode,1" > /sys/class/sec/tsp/cmd
echo "fix_active_mode,1" > /sys/class/sec/tsp/cmd
echo "report_rate,1" > /sys/class/sec/tsp/cmd
'
