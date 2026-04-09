# 模块脚手架说明

新增业务模块时，请优先参考这份清单。

## 建议目录

```text
lib/src/features/order/
  README.md
  presentation/
    README.md
    pages/
    widgets/
  application/
    README.md
  domain/
    README.md
  data/
    README.md
```

## 各目录职责

- `README.md`：说明模块负责什么、不负责什么
- `presentation/pages`：路由页面入口
- `presentation/widgets`：当前模块专属组件
- `application`：模块编排逻辑、用例
- `domain`：业务抽象、实体、规则
- `data`：仓储实现、mapper、本地或远端数据源

## 创建规则

1. 先写 `README.md`，再开始写代码。
2. 第一个页面先保持可进入、可运行、可扩展。
3. 先放占位实现，不要过早抽象。
4. 某段代码至少出现第二次真实复用后，再考虑移动到 `shared`。
