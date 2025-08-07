# KeyboardDismisser 使用文档

## 概述

KeyboardDismisser 是一个增强版的 Flutter Widget，用于通过各种手势操作来关闭键盘。

## 主要特性

- ✨ **多种手势支持** - 支持 40+ 种手势类型
- 🎯 **滚动关闭键盘** - 支持滚动时自动关闭键盘
- ⚡ **预设手势配置** - 提供标准配置简化使用
- 🔄 **条件取消焦点** - 智能检测是否需要取消焦点，提升性能
- 🐛 **调试模式支持** - 内置错误处理和调试信息
- ⏱️ **延迟关闭选项** - 支持延迟关闭键盘
- 📱 **扩展方法** - 提供便捷的扩展方法

## 安装使用

将 `keyboard_dismisser.dart` 文件添加到您的项目中，然后导入：

```dart
import 'keyboard_dismisser.dart';
```

## 基本用法

### 1. 标准配置（推荐）

```dart
KeyboardDismisser.standard(
  child: YourContentWidget(),
)
```

### 2. 自定义手势配置

```dart
KeyboardDismisser(
  gestures: [
    GestureType.onTap,
    GestureType.onPanUpdateAnyDirection,
  ],
  child: YourContentWidget(),
)
```

### 3. 使用扩展方法（最简单）

```dart
YourContentWidget().dismissKeyboard()
```

## 构造函数

### KeyboardDismisser()

标准构造函数，提供完全自定义的配置选项。

```dart
const KeyboardDismisser({
  Key? key,
  Widget? child,
  HitTestBehavior? behavior,
  List<GestureType> gestures = const [GestureType.onTap],
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  bool excludeFromSemantics = false,
  bool dismissOnScroll = false,
  Duration? delay,
  VoidCallback? onKeyboardDismissed,
})
```

### KeyboardDismisser.standard()

便捷构造函数，使用标准手势配置。

```dart
const KeyboardDismisser.standard({
  Key? key,
  Widget? child,
  HitTestBehavior? behavior,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  bool excludeFromSemantics = false,
  bool dismissOnScroll = true,
  Duration? delay,
  VoidCallback? onKeyboardDismissed,
})
```

## 参数详解

| 参数 | 类型 | 默认值 | 描述 |
|------|------|--------|------|
| `child` | Widget? | null | 子组件 |
| `behavior` | HitTestBehavior? | null | 手势检测器的行为方式 |
| `gestures` | List<GestureType> | [GestureType.onTap] | 触发键盘关闭的手势列表 |
| `dragStartBehavior` | DragStartBehavior | DragStartBehavior.start | 拖拽开始行为 |
| `excludeFromSemantics` | bool | false | 是否从语义树中排除 |
| `dismissOnScroll` | bool | false | 是否在滚动时关闭键盘 |
| `delay` | Duration? | null | 关闭键盘前的延迟时间 |
| `onKeyboardDismissed` | VoidCallback? | null | 键盘关闭后的回调 |

## 支持的手势类型

### 点击手势
- `onTap` - 单击
- `onTapDown` - 按下
- `onTapUp` - 抬起
- `onTapCancel` - 取消点击
- `onSecondaryTapDown` - 次要按下
- `onSecondaryTapUp` - 次要抬起
- `onSecondaryTapCancel` - 取消次要点击
- `onDoubleTap` - 双击

### 长按手势
- `onLongPress` - 长按
- `onLongPressStart` - 长按开始
- `onLongPressMoveUpdate` - 长按移动更新
- `onLongPressUp` - 长按抬起
- `onLongPressEnd` - 长按结束

### 垂直拖拽手势
- `onVerticalDragDown` - 垂直拖拽按下
- `onVerticalDragStart` - 垂直拖拽开始
- `onVerticalDragUpdate` - 垂直拖拽更新
- `onVerticalDragEnd` - 垂直拖拽结束
- `onVerticalDragCancel` - 取消垂直拖拽

### 水平拖拽手势
- `onHorizontalDragDown` - 水平拖拽按下
- `onHorizontalDragStart` - 水平拖拽开始
- `onHorizontalDragUpdate` - 水平拖拽更新
- `onHorizontalDragEnd` - 水平拖拽结束
- `onHorizontalDragCancel` - 取消水平拖拽

### 3D Touch 手势
- `onForcePressStart` - 3D Touch 开始
- `onForcePressPeak` - 3D Touch 峰值
- `onForcePressUpdate` - 3D Touch 更新
- `onForcePressEnd` - 3D Touch 结束

### 平移手势
- `onPanDown` - 平移按下
- `onPanStart` - 平移开始
- `onPanUpdateAnyDirection` - 任意方向平移更新
- `onPanUpdateDownDirection` - 向下平移更新
- `onPanUpdateUpDirection` - 向上平移更新
- `onPanUpdateLeftDirection` - 向左平移更新
- `onPanUpdateRightDirection` - 向右平移更新
- `onPanEnd` - 平移结束
- `onPanCancel` - 取消平移

### 缩放手势
- `onScaleStart` - 缩放开始
- `onScaleUpdate` - 缩放更新
- `onScaleEnd` - 缩放结束

## 使用示例

### 示例 1：基础使用

```dart
class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: KeyboardDismisser.standard(
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(hintText: '用户名'),
            ),
            TextField(
              decoration: InputDecoration(hintText: '密码'),
              obscureText: true,
            ),
            ElevatedButton(
              onPressed: () {},
              child: Text('登录'),
            ),
          ],
        ),
      ),
    );
  }
}
```

### 示例 2：自定义手势配置

```dart
class ChatPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: KeyboardDismisser(
        gestures: [
          GestureType.onTap,
          GestureType.onPanUpdateUpDirection, // 向上滑动关闭键盘
        ],
        dismissOnScroll: true, // 滚动时关闭键盘
        onKeyboardDismissed: () {
          print('键盘已关闭');
        },
        child: ListView(
          children: [
            // 聊天消息列表
            TextField(
              decoration: InputDecoration(hintText: '输入消息...'),
            ),
          ],
        ),
      ),
    );
  }
}
```

### 示例 3：延迟关闭键盘

```dart
class FormPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: KeyboardDismisser(
        delay: Duration(milliseconds: 200), // 延迟200ms关闭
        onKeyboardDismissed: () {
          // 执行一些清理工作
          print('键盘关闭，执行表单验证');
        },
        child: YourFormWidget(),
      ),
    );
  }
}
```

### 示例 4：使用扩展方法

```dart
class SimplePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextField(decoration: InputDecoration(hintText: '搜索')),
          Expanded(child: ListView(...)),
        ],
      ).dismissKeyboard(), // 使用扩展方法
    );
  }
}
```

## 高级用法

### 方向性平移手势

KeyboardDismisser 支持检测特定方向的平移手势：

```dart
KeyboardDismisser(
  gestures: [
    GestureType.onPanUpdateDownDirection, // 只有向下滑动才关闭键盘
    GestureType.onPanUpdateUpDirection,   // 只有向上滑动才关闭键盘
  ],
  child: YourWidget(),
)
```

### 结合滚动监听

```dart
KeyboardDismisser.standard(
  dismissOnScroll: true, // 启用滚动关闭
  child: SingleChildScrollView(
    child: Column(
      children: [
        // 表单字段
      ],
    ),
  ),
)
```

## 性能优化

1. **条件取消焦点**：组件会检查是否有活动的焦点再执行取消操作
2. **错误处理**：内置错误捕获，避免应用崩溃
3. **智能方向检测**：对于方向性手势，会智能判断主要移动方向

## 注意事项

- 在调试模式下，错误信息会打印到控制台
- 建议在表单页面使用 `KeyboardDismisser.standard()` 配置
- 对于复杂的手势需求，可以组合多个 `GestureType`
- 滚动关闭功能只在包含滚动组件的页面中有效

## 兼容性

- Flutter SDK: >= 2.0.0
- 支持 iOS、Android、Web、Desktop 平台
- 兼容所有 Flutter 版本的手势系统

## 贡献与反馈

如果您在使用过程中遇到问题或有改进建议，欢迎提交 Issue 或 Pull Request。