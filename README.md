# SwiftUI iOS SkeletonUI Loading Placeholder Demo

## 简介

这个 Demo 演示 `SkeletonUI` 如何把真实内容骨架化。

## 快速开始

### 环境要求

- Xcode 15+
- XcodeGen
- iOS 17+

### 运行

```bash
cd swiftui-ios-skeletonui-loading-placeholder-demo
xcodegen generate
open SwiftUIiOSSkeletonUILoadingPlaceholderDemo.xcodeproj
```

## 注意事项

- 示例先渲染占位，再延迟 2 秒填入真实数据。
- 重点看 `.skeleton(with:)` 如何贴在真实视图上。

## 教程

1. 占位态不是单独页面，而是直接套在真实组件上。
2. `users.isEmpty` 充当 loading flag。
3. 数据回来后，骨架自动消失。

## 关键代码

- `Sources/ContentView.swift`
