# iAirTicket Figma Handoff

## 设计目标

- iPhone: 承担完整 MVP 交互，包含搜索、价格趋势、航班推荐、提醒、抢票辅助、优惠券。
- Apple Watch: 只展示关键低价信息与提醒状态，不承载复杂筛选。
- MacBook: 只展示同步结果、价格监控状态与设备联动，不承担主操作流。
- 视觉风格: 接近 SwiftUI 的大圆角卡片、浅色毛玻璃、分组式信息层级、清晰状态色。

## 推荐 Figma 画板

- `iPhone Home` 390 x 844
- `Apple Watch Alert` 198 x 242
- `Mac Overview` 1440 x 900

## 组件拆分

### iPhone

- `Status Bar`
- `Top Price Card`
  - 标题: 今日低价追踪
  - 航线: 上海 -> 东京
  - 日期胶囊按钮
  - 出行模式 Segmented Control
  - 预测最低价
  - 趋势状态
  - 价格柱状趋势图
- `Quick Action Tiles`
  - 智能提醒
  - 抢票辅助
- `Flight Recommendation Card`
  - Section Header
  - Flight Row x3
- `Utility Cards`
  - 自动播报
  - 优惠券
- `Tab Bar`

### Apple Watch

- `Alert Pill`
- `Route Summary`
- `Price Highlight`
- `Status Cards`
  - 航班号与起飞时间
  - 提醒同步状态
- `Primary Button`

### MacBook

- `Window Top Bar`
- `Sidebar`
- `Overview Hero Card`
- `Info Stat Cards` x3
- `Tracking Table`

## Design Tokens

### 颜色

- `Primary Blue`: `#3E78FF`
- `Primary Blue Soft`: `#DCE7FF`
- `Success Green`: `#18A06F`
- `Accent Orange`: `#FF9F4D`
- `Text Primary`: `#172033`
- `Text Secondary`: `#5F6C87`
- `Surface Glass`: `rgba(255,255,255,0.72)`
- `Stroke Soft`: `rgba(110,134,179,0.22)`
- `Background`: `#EEF4FF`

### 圆角

- `Radius XL`: `32`
- `Radius LG`: `24`
- `Radius MD`: `18`
- `Radius SM`: `14`
- `Pill`: `999`

### 阴影

- `Device Shadow`: `0 24 80 rgba(39,73,143,0.16)`
- `Card Shadow`: `0 18 45 rgba(81,108,162,0.14)`

### 字体建议

- Figma 中优先使用 `SF Pro Display` 或 `SF Pro Text`
- Web 原型使用 `Outfit + Apple system fallback`
- 标题强调层级，正文保持清爽与高可读性

## SwiftUI 对应关系

- `ios-card` -> `RoundedRectangle + .ultraThinMaterial`
- `search-chip-row` -> `Picker(.segmented)` 视觉变体
- `flight-list` -> `List / VStack + grouped card rows`
- `tabbar` -> `TabView`
- `watch-card` -> `List row / small info card`
- `mac-info-card` -> `GroupBox / card container`

## Figma 搭建顺序

1. 先建立颜色、圆角、阴影、文本样式四类基础变量。
2. 再做 3 个 device frame，统一外层背景与设备容器。
3. 先抽公共卡片组件，再拼装 iPhone 主界面。
4. Watch 与 Mac 直接复用 iPhone 的状态色与信息卡风格。
5. 最后补交互态: 默认、选中、提醒触发、成功同步。

## HTML 对应文件

- 页面结构: `index.html`
- 样式定义: `styles.css`
