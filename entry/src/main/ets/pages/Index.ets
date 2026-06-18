import router from '@ohos.router';
import common from '@ohos.app.ability.common';
import { BillRecord } from '../model/BillRecord';
import { MonthlySummary } from '../model/MonthlySummary';
import { deleteBill, formatMonth, loadBills } from '../store/BillStore';
import { buildMonthlySummary } from '../store/SummaryStore';

@Entry
@Component
struct Index {
  @State currentMonth: Date = new Date();
  @State bills: BillRecord[] = [];
  @State summary: MonthlySummary = { month: '', income: 0, expense: 0, balance: 0, budget: 3000 };

  aboutToAppear(): void {
    this.loadData();
  }

  onPageShow(): void {
    this.loadBillsOnly();
  }

  async loadData(): Promise<void> {
    const context = getContext(this) as common.UIAbilityContext;
    this.summary = await buildMonthlySummary(context, this.currentMonth);
    await this.loadBillsOnly();
  }

  async loadBillsOnly(): Promise<void> {
    const context = getContext(this) as common.UIAbilityContext;
    this.bills = await loadBills(context, this.currentMonth);
  }

  async removeBill(id: string): Promise<void> {
    const context = getContext(this) as common.UIAbilityContext;
    await deleteBill(context, this.currentMonth, id);
    this.bills = this.bills.filter((item: BillRecord) => item.id !== id);
    this.summary = await buildMonthlySummary(context, this.currentMonth);
  }

  build() {
    Column() {
      Row() {
        Text('轻账本')
          .fontSize(28)
          .fontWeight(FontWeight.Bold)
          .fontColor('#202124')
        Blank()
        Button('预算')
          .fontSize(14)
          .backgroundColor('#E8F0FF')
          .fontColor('#2563EB')
          .onClick(() => router.pushUrl({ url: 'pages/BudgetSettings' }))
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 18 })

      Text(formatMonth(this.currentMonth))
        .fontSize(14)
        .fontColor('#6B7280')
        .width('100%')
        .padding({ left: 20, top: 4, bottom: 12 })

      Column() {
        Text('本月结余')
          .fontSize(15)
          .fontColor('#FFFFFF')
        Text(`¥ ${this.summary.balance}`)
          .fontSize(34)
          .fontWeight(FontWeight.Bold)
          .fontColor('#FFFFFF')
          .margin({ top: 8 })
        Row() {
          Text(`收入 ¥${this.summary.income}`)
            .fontSize(15)
            .fontColor('#DCEBFF')
            .layoutWeight(1)
          Text(`支出 ¥${this.summary.expense}`)
            .fontSize(15)
            .fontColor('#DCEBFF')
        }
        .width('100%')
        .margin({ top: 8 })
        Text(`预算剩余 ¥${this.summary.budget - this.summary.expense}`)
          .fontSize(15)
          .fontColor('#DCEBFF')
          .margin({ top: 6 })
      }
      .width('90%')
      .padding(22)
      .borderRadius(24)
      .backgroundColor('#2563EB')

      Button('新增账单')
        .width('90%')
        .height(48)
        .margin({ top: 18, bottom: 10 })
        .backgroundColor('#111827')
        .fontColor('#FFFFFF')
        .onClick(() => router.pushUrl({ url: 'pages/AddBill' }))

      Grid() {
        GridItem() {
          Button('最近账单')
            .width('100%')
            .height(44)
            .backgroundColor('#E8F0FF')
            .fontColor('#2563EB')
            .onClick(() => router.pushUrl({ url: 'pages/RecentBills' }))
        }
        GridItem() {
          Button('分类统计')
            .width('100%')
            .height(44)
            .backgroundColor('#E8F0FF')
            .fontColor('#2563EB')
            .onClick(() => router.pushUrl({ url: 'pages/CategoryStats' }))
        }
      }
      .columnsTemplate('1fr 1fr')
      .columnsGap(10)
      .width('90%')
      .height(44)
      .margin({ bottom: 12 })

      Text('本月账单')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .width('100%')
        .padding({ left: 20, bottom: 8 })

      if (this.bills.length === 0) {
        Column() {
          Text('暂无账单')
            .fontSize(18)
            .fontColor('#6B7280')
          Text('点击上方按钮记录收入或支出')
            .fontSize(14)
            .fontColor('#9CA3AF')
            .margin({ top: 6 })
        }
        .width('90%')
        .padding(28)
        .borderRadius(18)
        .backgroundColor('#FFFFFF')
      } else {
        List() {
          ForEach(this.bills, (item: BillRecord) => {
            ListItem() {
              Row() {
                Column() {
                  Text(item.title)
                    .fontSize(17)
                    .fontWeight(FontWeight.Medium)
                  Text(`${item.category} · ${item.date}`)
                    .fontSize(13)
                    .fontColor('#6B7280')
                    .margin({ top: 4 })
                }
                .layoutWeight(1)
                Text(`${item.type === 'expense' ? '-' : '+'}¥${item.amount}`)
                  .fontSize(16)
                  .fontColor(item.type === 'expense' ? '#EF4444' : '#16A34A')
                  .margin({ right: 10 })
                Button('删')
                  .fontSize(12)
                  .backgroundColor('#FEE2E2')
                  .fontColor('#B91C1C')
                  .onClick(() => this.removeBill(item.id))
              }
              .width('100%')
              .padding(16)
              .borderRadius(16)
              .backgroundColor('#FFFFFF')
              .margin({ bottom: 10 })
            }
          }, (item: BillRecord) => item.id)
        }
        .width('90%')
        .layoutWeight(1)
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F7FAFF')
  }
}

