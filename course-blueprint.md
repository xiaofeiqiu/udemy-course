# 课程总纲

## 一句话定位

Build a reusable Godot 4 Action RPG Kit with skills, items, loot, quests, save/load, and roguelite rooms.

## 中文定位

用 Godot 4 从零做一个可玩的 Action RPG，并把它逐步整理成可复用的 RPG / roguelite kit。

## 目标学生

适合：

1. 会 Godot 基础操作，能创建 Scene、Node、Script。
2. 会基础 GDScript：变量、函数、信号、数组、字典、类。
3. 想做 2D RPG、Action RPG、roguelite、survivor-like 或 dungeon crawler。
4. 想学习如何把游戏 demo 组织成可复用系统。

不适合：

1. 完全没有 Godot 经验的学生。
2. 只想学习美术、关卡设计、商业发行的学生。
3. 期待完整 MMORPG、复杂经济系统、联网、编辑器插件工具链的学生。

## 学生最终能做什么

完成课程后，学生应该能：

1. 做出一个可玩的 2D Action RPG combat loop。
2. 用 Component 管理角色状态。
3. 用 Action 表达攻击、施法、使用物品、交互。
4. 用 Effect 组合伤害、治疗、给物品、生成场景、推进任务。
5. 用 Resource Definition 配置技能、道具、敌人、掉落表、任务、房间。
6. 用 Event 连接 UI、音效、VFX、任务和掉落。
7. 做基础 save/load。
8. 做一个最小 roguelite run loop。
9. 新增自己的模块，例如 crafting、status effect 或 shrine reward。

## 核心教学原则

每一章必须满足：

```text
一个可见游戏结果
一个新技术点
一个新抽象或一个已有抽象的自然扩展
项目仍然可运行
```

禁止采用：

```text
先写混乱 demo，后面大规模推翻
一开始讲完整 framework
一章同时引入多个核心抽象
```

采用：

```text
先出现游戏问题
再给这个问题命名
再把代码整理到清晰边界
```

## 课程主抽象

```text
Actor       游戏里能行动的对象
Component   Actor 的状态和局部能力
Action      Actor 正在做的行为过程
Effect      Action 造成的立即结果
Definition  Inspector 中配置的静态数据
Event       系统之间的通知
Module      后期组织相关代码的边界
Service     跨对象协调器
```

## 课程分段

### Part 1: Build The Game Loop

目标：学生先看到游戏能玩，但代码从第一天就有边界。

产出：

```text
玩家移动
敌人
血量
攻击
死亡
敌人追击
```

### Part 2: Turn The Game Into A Kit

目标：把可玩功能抽成可复用系统。

产出：

```text
技能
道具
背包
掉落表
任务
UI / Audio / VFX 反馈
```

### Part 3: Extend The Kit

目标：加入可维护项目需要的结构。

产出：

```text
存档
房间定义
一局状态
随机奖励
模块组织
自定义模块
```

## 课程卖点

1. 不是只做 demo，而是做可迁移的 kit。
2. 不是抽象架构课，每章都有游戏画面变化。
3. 学生会学到 Godot Resource / Scene / Signal 的组合方式。
4. RPG 和 roguelite 共享同一套 Action / Effect 思维模型。
5. 最终项目可以作为学生自己游戏的 starting point。

## 范围控制

第一版不做：

1. 联网。
2. 复杂装备词条。
3. 完整商店经济。
4. 大型程序化地图生成。
5. 编辑器插件。
6. 复杂行为树。
7. 多存档槽 UI。
8. 商业发行流程。
9. 3D。
10. 完整美术 pipeline。

