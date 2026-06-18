import router from '@ohos.router';
import common from '@ohos.app.ability.common';
import { BillRecord } from '../model/BillRecord';
import { formatMonth, loadBills } from '../store/BillStore';
import { addMonths } from '../store/SummaryStore';

@Entry
@Component
struct RecentBills {
  @State selectedMonth: Date = new Date();
  @State bills: BillRecord[] = [];

  aboutToAppear(): void {
    this.loadData();
  }

  async loadData(): Promise<void> {
    const context = getContext(this) as common.UIAbilityContext;
    this.bills = await loadBills(context, this.selectedMonth);
  }

  async moveMonth(offset: number): Promise<void> {
    this.selectedMonth = addMonths(this.selectedMonth, offset);
    if (offset < 0) {
      await this.loadData();
    }
  }

  build() {
    Column() {
      Row() {
        Button('返回')
          .backgroundColor('#E8F0FF')
          .fontColor('#2563EB')
          .onClick(() => router.back())
        Text('最近账单')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 16 })
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 18, bottom: 18 })

      Row() {
        Button('上月')
          .backgroundColor('#E8F0FF')
          .fontColor('#2563EB')
          .onClick(() => this.moveMonth(-1))
        Text(formatMonth(this.selectedMonth))
          .fontSize(18)
          .fontWeight(FontWeight.Medium)
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
        Button('下月')
          .backgroundColor('#E8F0FF')
          .fontColor('#2563EB')
          .onClick(() => this.moveMonth(1))
      }
      .width('90%')
      .margin({ bottom: 14 })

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
    .width('100%')
    .height('100%')
    .backgroundColor('#F7FAFF')
  }
}

