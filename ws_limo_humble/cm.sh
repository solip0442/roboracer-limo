#!/bin/bash
# control_mode 계속 보기 (1이어야 코드로 주행). 끄기: Ctrl+C
source /opt/ros/humble/setup.bash
source /home/wego/wego_ws/install/setup.bash 2>/dev/null
source "$(dirname "$0")/config.sh" 2>/dev/null
ros2 topic echo /limo_status --no-daemon | grep --line-buffered control_mode
