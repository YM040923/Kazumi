# Kazumi · 界面改版 · 项目演变与接手指南

本分支保留桌面与阅读式浏览界面的改造。主线和后续保全的界面实验分开记录，不要把存档分支误认成正式发行版。

**接手分支**：[`main`](https://github.com/YM040923/Kazumi/tree/main) · [核对时的文件树 `4667594c`](https://github.com/YM040923/Kazumi/tree/4667594cb017ecffa959814d7588777031a0e939) · 可对照的发行标签：[ui-redesign-v0.1.0](https://github.com/YM040923/Kazumi/releases/tag/ui-redesign-v0.1.0)

上游：[Predidit/Kazumi](https://github.com/Predidit/Kazumi)。以下区分继承能力和本分支的维护记录，原许可及署名见仓库。

## 为什么这样做

对已有功能重新组织入口时，搜索、发现筛选与播放器窗口行为是三个不同问题。部分桌面探索单独保存在归档分支，便于按功能找回而不覆盖主线。

## 关键变化

日期按 Git 记录的 UTC 提交日排列；分支并行时，以对应提交和文件树为准。

### 2026-06-18

- **建立重建基线** · [`94aea4e`](https://github.com/YM040923/Kazumi/commit/94aea4e6b8e27f3bafdfaf8a352de43bbd6bf548)  
  把界面重建的起点留在版本历史中，方便比较前后行为。
- **搜索页重建** · [`ba7fb0e`](https://github.com/YM040923/Kazumi/commit/ba7fb0eedc4462c7f30b2e347a4446056fd93cd6)  
  媒体搜索页独立改造，和后续以图搜番的工作分开。

### 2026-06-19

- **让筛选影响搜索结果** · [`f4b4157`](https://github.com/YM040923/Kazumi/commit/f4b4157b5968f91af269df2c57e4e671e99d8b3f)  
  发现页筛选连到实际检索，不能只看选中态是否变色。

### 2026-07-07

- **分离桌面控件与视频页面** · [`8463c92`](https://github.com/YM040923/Kazumi/commit/8463c92cd5a4cc75ece6375038f0444db41c45ea)  
  视频页不再重复显示全局窗口控件。

### 2026-07-08

- **保留上游变化观察** · [`4667594`](https://github.com/YM040923/Kazumi/commit/4667594cb017ecffa959814d7588777031a0e939)  
  主线留下与上游同步检查有关的修正。

### 2026-12-13

- **补存另一条桌面设计线** · [`9ed567e`](https://github.com/YM040923/Kazumi/commit/9ed567e7975b43db0073817eaacf04b5ab2a4d1f)  
  在 archive/local-ui-20261214 保存窗口控件、卡片和布局差异。这次是保全历史，不代表已经合入 main。

## 两个可核对的入口

- `main`：默认维护线，已发布的 UI 版本见 `ui-redesign-v0.1.0`。
- [archive/local-ui-20261214](https://github.com/YM040923/Kazumi/tree/archive/local-ui-20261214)：历史界面差异。请先比较树与依赖，再决定是否选取特定改动。

## 从哪里读起

以下链接固定到核对时的版本。开始修改前请比较接手分支的后续变化。

- [`lib`](https://github.com/YM040923/Kazumi/tree/4667594cb017ecffa959814d7588777031a0e939/lib)
- [`test`](https://github.com/YM040923/Kazumi/tree/4667594cb017ecffa959814d7588777031a0e939/test)
- [`docs`](https://github.com/YM040923/Kazumi/tree/4667594cb017ecffa959814d7588777031a0e939/docs)
- [`pubspec.yaml`](https://github.com/YM040923/Kazumi/blob/4667594cb017ecffa959814d7588777031a0e939/pubspec.yaml)

## 下一次怎样验证

先选主线或归档线。试搜索、筛选、详情回退，以及窗口和全屏切换；检查右上角窗口按钮没有重复且能恢复。需要移植设计时逐项对比，不要整棵覆盖。

记录整理于 2026-12-14。本页描述版本证据和建议验证方法，不代表重新构建、部署或验收。
