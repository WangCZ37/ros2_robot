--- USAGE_SUMMARY.md (原始)


+++ USAGE_SUMMARY.md (修改后)
# JetRover 机器人完整仿真系统 - 使用摘要

## 项目概述

这是一个基于ROS2的JetRover机器人完整仿真系统，无需硬件连接即可进行开发和测试。系统提供了完整的机器人功能仿真，包括SLAM建图、自主导航、传感器仿真等。

## 项目文件结构

```
/workspace/
├── src/                           # ROS2源码包
│   ├── jetrover_description/      # 机器人URDF描述
│   ├── jetrover_control/          # 控制接口
│   ├── jetrover_gazebo/           # Gazebo仿真
│   ├── jetrover_slam/             # SLAM建图
│   ├── jetrover_navigation/       # 导航系统
│   ├── jetrover_vision/           # 计算机视觉
│   └── jetrover_interfaces/       # 接口定义
├── README.md                     # 项目概述
├── SIMULATION_GUIDE.md           # 仿真系统详细指南
├── start_simulation.sh           # 一键启动脚本
├── launch_all_simulations.sh     # 启动所有仿真组件
└── control_robot_sim.sh          # 机器人控制脚本
```

## 快速启动步骤

### 1. 环境准备（首次运行时）

如果系统中没有安装ROS2 Humble，需要先安装：

```bash
# 添加ROS2软件源
sudo apt update
sudo apt install -y curl gnupg lsb-release
curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.key | gpg --dearmor -o /usr/share/keyrings/ros-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/ros-archive-keyring.gpg] http://packages.ros.org/ros2/ubuntu $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/ros2.list

# 安装ROS2 Humble
sudo apt update
sudo apt install -y ros-humble-desktop ros-humble-cv-bridge ros-humble-tf2-tools ros-humble-diagnostic-updater
sudo apt install -y python3-colcon-common-extensions python3-rosdep python3-vcstool
sudo apt install -y ros-humble-gazebo-ros ros-humble-gazebo-ros-pkgs ros-humble-gazebo-dev
```

### 2. 项目构建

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

### 3. 启动仿真

#### 方式一：一键启动（推荐）
```bash
./start_simulation.sh
```

#### 方式二：启动所有仿真组件
```bash
./launch_all_simulations.sh
```

## 仿真功能

### 核心功能
- ✅ 机器人3D模型显示
- ✅ 激光雷达仿真
- ✅ IMU数据仿真
- ✅ 深度相机仿真
- ✅ SLAM建图仿真
- ✅ 自主导航仿真
- ✅ 运动控制仿真
- ✅ 手势识别仿真
- ✅ 物体跟踪仿真
- ✅ 路径规划仿真

### 机器人类型支持
- `JetRover_Mecanum` - 全向轮机器人
- `JetRover_Tank` - 履带式机器人
- `JetRover_Ackermann` - 阿克曼转向机器人

### 激光雷达类型支持
- `A1`, `A2`, `S2L`, `LD14P`, `G4`

## 机器人控制

### 基础控制命令
```bash
# 前进
ros2 topic pub /cmd_vel geometry_msgs/Twist "{linear: {x: 0.2, y: 0.0, z: 0.0}, angular: {x: 0.0, y: 0.0, z: 0.0}}" -1

# 左转
ros2 topic pub /cmd_vel geometry_msgs/Twist "{linear: {x: 0.0, y: 0.0, z: 0.0}, angular: {x: 0.0, y: 0.0, z: 0.5}}" -1

# 右转
ros2 topic pub /cmd_vel geometry_msgs/Twist "{linear: {x: 0.0, y: 0.0, z: 0.0}, angular: {x: 0.0, y: 0.0, z: -0.5}}" -1

# 停止
ros2 topic pub /cmd_vel geometry_msgs/Twist "{linear: {x: 0.0, y: 0.0, z: 0.0}, angular: {x: 0.0, y: 0.0, z: 0.0}}" -1
```

### 使用控制脚本
```bash
./control_robot_sim.sh move_forward
./control_robot_sim.sh turn_left
./control_robot_sim.sh turn_right
./control_robot_sim.sh stop
```

## 系统架构

本项目采用基于ROS2的时间同步仿真模式，通过以下方式实现完全的软件仿真：

1. **时间同步**: 所有节点使用仿真时间(`use_sim_time=true`)保持同步
2. **虚拟传感器**: 生成虚拟传感器数据替代真实硬件输入
3. **运动模型**: 使用运动学模型模拟机器人移动
4. **环境交互**: 通过预设环境数据模拟现实世界交互

## 故障排除

- 如果出现"command not found"错误，请检查ROS2是否正确安装
- 如果编译失败，请检查依赖包是否完整安装
- 如果Gazebo无法启动，请检查图形驱动和OpenGL支持
- 仿真时间不同步问题：确认`use_sim_time`设置为`true`

## 文档资源

- `README.md` - 项目概述和快速开始
- `SIMULATION_GUIDE.md` - 详细仿真系统指南
- `USAGE_SUMMARY.md` - 当前文档，使用摘要

---

现在您已经拥有了完整的软件仿真能力，无需任何硬件设备即可开发和测试JetRover机器人的各项功能。祝您使用愉快！