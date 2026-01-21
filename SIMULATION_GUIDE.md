--- SIMULATION_GUIDE.md (原始)


+++ SIMULATION_GUIDE.md (修改后)
# JetRover 机器人仿真系统完整指南

## 1. 系统要求

- Ubuntu 22.04 LTS
- ROS2 Humble Hawksbill
- Gazebo Garden
- Python 3.10+

## 2. ROS2 安装

如果系统中未安装ROS2 Humble，请按以下步骤安装：

```bash
# 添加ROS2软件源
sudo apt update
sudo apt install -y curl gnupg lsb-release
curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.key | gpg --dearmor -o /usr/share/keyrings/ros-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/ros-archive-keyring.gpg] http://packages.ros.org/ros2/ubuntu $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/ros2.list

# 安装ROS2 Humble
sudo apt update
sudo apt install -y ros-humble-desktop ros-humble-cv-bridge ros-humble-tf2-tools ros-humble-diagnostic-updater

# 安装额外工具
sudo apt install -y python3-colcon-common-extensions python3-rosdep python3-vcstool

# 安装Gazebo仿真器
sudo apt install -y ros-humble-gazebo-ros ros-humble-gazebo-ros-pkgs ros-humble-gazebo-dev
```

## 3. 环境预设

本仿真系统已预设以下环境变量：
- `LIDAR_TYPE=A1`
- `MACHINE_TYPE=JetRover_Mecanum`
- `HOST=jetbot`
- `MASTER=jetbot`
- `use_sim_time=true`

## 4. 启动仿真

### 方法一：一键启动（推荐）
```bash
./start_simulation.sh
```

### 方法二：启动所有仿真组件
```bash
./launch_all_simulations.sh
```

### 方法三：分步启动
1. 编译项目：
```bash
cd /workspace
colcon build --symlink-install --packages-select \
    jetrover_description \
    jetrover_control \
    jetrover_gazebo \
    jetrover_slam \
    jetrover_navigation \
    jetrover_vision \
    jetrover_interfaces
source install/setup.bash
```

2. 启动机器人模型显示：
```bash
ros2 launch jetrover_description display.launch.py
```

3. 启动Gazebo仿真环境：
```bash
ros2 launch jetrover_gazebo world.launch.py
```

4. 启动SLAM建图仿真：
```bash
ros2 launch jetrover_slam slam.launch.py sim:=true
```

5. 启动导航仿真：
```bash
ros2 launch jetrover_navigation navigation.launch.py sim:=true
```

6. 启动控制器：
```bash
ros2 launch jetrover_control teleop_keyboard.launch.py
```

## 5. 机器人控制

使用以下命令控制机器人运动：
- 前进：`ros2 topic pub /cmd_vel geometry_msgs/Twist "{linear: {x: 0.2, y: 0.0, z: 0.0}, angular: {x: 0.0, y: 0.0, z: 0.0}}" -1`
- 左转：`ros2 topic pub /cmd_vel geometry_msgs/Twist "{linear: {x: 0.0, y: 0.0, z: 0.0}, angular: {x: 0.0, y: 0.0, z: 0.5}}" -1`
- 右转：`ros2 topic pub /cmd_vel geometry_msgs/Twist "{linear: {x: 0.0, y: 0.0, z: 0.0}, angular: {x: 0.0, y: 0.0, z: -0.5}}" -1`
- 停止：`ros2 topic pub /cmd_vel geometry_msgs/Twist "{linear: {x: 0.0, y: 0.0, z: 0.0}, angular: {x: 0.0, y: 0.0, z: 0.0}}" -1`

或者使用控制脚本：
```bash
./control_robot_sim.sh move_forward
./control_robot_sim.sh turn_left
./control_robot_sim.sh turn_right
./control_robot_sim.sh stop
```

## 6. 功能模块

### 6.1 机器人描述
- URDF模型定义
- 传感器位置配置
- 物理属性设置

### 6.2 SLAM建图
- 使用`slam_toolbox`包进行实时建图
- 支持仿真时间同步 (`use_sim_time=true`)
- 地图保存与加载功能

### 6.3 自主导航
- AMCL定位
- 全局与局部路径规划
- 障碍物避障

### 6.4 传感器仿真
- 激光雷达数据仿真
- IMU数据仿真
- 深度相机仿真

### 6.5 视觉系统
- 物体识别
- 手势识别
- 颜色追踪

## 7. 故障排除

- 如果出现"command not found"错误，请检查ROS2是否正确安装
- 如果编译失败，请检查依赖包是否完整安装
- 如果Gazebo无法启动，请检查图形驱动和OpenGL支持
- 仿真时间不同步问题：确认`use_sim_time`设置为`true`

## 8. 高级配置

### 8.1 更改机器人类型
支持以下机器人类型：
- `JetRover_Mecanum`：全向轮机器人
- `JetRover_Tank`：履带式机器人
- `JetRover_Ackermann`：阿克曼转向机器人

### 8.2 更改激光雷达类型
支持以下激光雷达：
- `A1`：思岚A1
- `A2`：思岚A2
- `Tiancare_C1`：天CREATOR-C1
- `none`：无激光雷达

## 9. 技术支持

如需技术支持，请参考官方文档或联系开发团队。