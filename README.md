# Budget Lite Harmony

Budget Lite Harmony 是一个基于 HarmonyOS / ArkTS 的个人预算记账 App 原型，主题聚焦日常收支记录和月度预算管理。

项目保持轻量：用户可以记录收入和支出，按月份查看账单，设置月度预算，并查看分类统计。数据默认保存在本地设备。

## 功能

- 记录账单标题、金额、类型、分类、日期和备注。
- 展示本月收入、支出、结余和预算剩余额度。
- 支持删除本月账单。
- 支持设置月度预算。
- 支持按月份查看最近账单。
- 支持查看当前月份分类支出统计。
- 使用 HarmonyOS Preferences 做本地持久化。

## 手动验证建议

1. 打开应用，确认首页展示本月财务概览。
2. 新增一条支出记录，例如 `午餐 / 支出 / 餐饮 / 25`。
3. 返回首页，检查本月支出和结余是否更新。
4. 新增一条收入记录，例如 `工资 / 收入 / 工资 / 5000`。
5. 删除记录，关闭并重新打开应用，检查记录是否仍被删除。
6. 尝试空标题、空分类、0 金额、负数金额等非法输入。
7. 修改月度预算，返回首页检查预算剩余额度。
8. 进入最近账单页切换月份，检查不同月份数据是否互不混淆。
9. 进入分类统计页，检查统计是否只覆盖当前月份支出。

## 项目结构

- `entry/src/main/ets/pages/Index.ets` - 首页
- `entry/src/main/ets/pages/AddBill.ets` - 新增账单页
- `entry/src/main/ets/pages/BudgetSettings.ets` - 月度预算设置页
- `entry/src/main/ets/pages/RecentBills.ets` - 最近账单页
- `entry/src/main/ets/pages/CategoryStats.ets` - 分类统计页
- `entry/src/main/ets/model/BillRecord.ets` - 账单记录模型
- `entry/src/main/ets/model/BudgetProfile.ets` - 预算配置模型
- `entry/src/main/ets/model/MonthlySummary.ets` - 月度汇总模型
- `entry/src/main/ets/store/BillStore.ets` - 账单本地数据读写
- `entry/src/main/ets/store/BudgetStore.ets` - 预算配置读写
- `entry/src/main/ets/store/SummaryStore.ets` - 统计汇总逻辑

## 开发

使用 DevEco Studio 打开本项目根目录，同步依赖后，在 HarmonyOS 模拟器或真机上运行 `entry` 模块。

