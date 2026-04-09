# Flutter 3.27.4 通用 AI 开发模板

本项目基于 Flutter 默认脚手架创建，并整理成一套适合中国团队协作、适合 AI 辅助开发继续扩展的空壳模板。

## 目标

- 项目从第一天开始就可以直接运行。
- 功能模块结构清晰，方便复制和扩展。
- 开发者与 AI 都能先读规则再写代码。
- 尽早控制耦合，避免后期业务膨胀后难以维护。

## 版本基线

- Flutter：`3.27.4`
- Dart：`>=3.6.2 <4.0.0`

## 目录概览

```text
lib/
  main.dart
  bootstrap.dart
  src/
    app/
    core/
    shared/
    features/
      home/
docs/
assets/
test/
```

## 建议先读

- `AGENTS.md`：AI 辅助开发入口规则
- `docs/development_constraints.md`：命名、拆分、耦合、组件封装等开发约束
- `docs/architecture.md`：目录职责与分层说明
- `docs/module_scaffold.md`：新增业务模块时的脚手架约定

## 快速开始

1. 准备 Flutter `3.27.4` 环境。
2. 执行 `flutter pub get`。
3. 执行 `flutter analyze`。
4. 执行 `flutter test`。
5. 新业务优先从 `features` 下新建模块开始，不要直接往 `main.dart` 塞逻辑。

## 当前状态

- 默认脚手架已生成。
- 默认计数器示例已移除。
- 已补齐模板入口、目录骨架、模块说明文档。
- `home` 功能模块作为后续新增模块的参考样例。
- 已内置“首页 -> 个人中心”跳转 demo，可直接作为新功能模块接入参考。
