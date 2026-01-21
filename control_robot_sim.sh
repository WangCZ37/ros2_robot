--- control_robot_sim.sh (原始)


+++ control_robot_sim.sh (修改后)
#!/bin/bash
# 机器人仿真控制脚本

if [ "$1" = "move_forward" ]; then
    ros2 topic pub /cmd_vel geometry_msgs/Twist "{linear: {x: 0.2, y: 0.0, z: 0.0}, angular: {x: 0.0, y: 0.0, z: 0.0}}" -1
elif [ "$1" = "turn_left" ]; then
    ros2 topic pub /cmd_vel geometry_msgs/Twist "{linear: {x: 0.0, y: 0.0, z: 0.0}, angular: {x: 0.0, y: 0.0, z: 0.5}}" -1
elif [ "$1" = "turn_right" ]; then
    ros2 topic pub /cmd_vel geometry_msgs/Twist "{linear: {x: 0.0, y: 0.0, z: 0.0}, angular: {x: 0.0, y: 0.0, z: -0.5}}" -1
elif [ "$1" = "stop" ]; then
    ros2 topic pub /cmd_vel geometry_msgs/Twist "{linear: {x: 0.0, y: 0.0, z: 0.0}, angular: {x: 0.0, y: 0.0, z: 0.0}}" -1
else
    echo "用法: $0 {move_forward|turn_left|turn_right|stop}"
    echo "示例: $0 move_forward"
fi