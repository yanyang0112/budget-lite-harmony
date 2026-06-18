import router from '@ohos.router';
import common from '@ohos.app.ability.common';
import { CategorySummary } from '../model/CategorySummary';
import { buildCategorySummary } from '../store/SummaryStore';
import { formatMonth } from '../store/BillStore';

@Entry
@Component
struct CategoryStats {
  @State selectedMonth: Date = new Date();
  @State summaries: CategorySummary[] = [];

  aboutToAppear(): void {
    this.loadData();
  }

  async loadData(): Promise<void> {
    const context = getContext(this) as common.UIAbilityContext;
    this.summaries = await buildCategorySummary(context, this.selectedMonth);
  }

  build() {
    Column() {
      Row() {
        Button('返回')
          .backgroundColor('#E8F0FF')
          .fontColor('#2563EB')
          .onClick(() => router.back())
        Text('分类统计')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 16 })
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 18, bottom: 12 })

      Text(formatMonth(this.selectedMonth))
        .fontSize(15)
        .fontColor('#6B7280')
        .width('90%')
        .margin({ bottom: 12 })

      List() {
        ForEach(this.summaries, (item: CategorySummary) => {
          ListItem() {
            Row() {
              Column() {
                Text(item.category)
                  .fontSize(18)
                  .fontWeight(FontWeight.Medium)
                Text(`${item.count} 笔`)
                  .fontSize(13)
                  .fontColor('#6B7280')
                  .margin({ top: 4 })
              }
              .layoutWeight(1)
              Text(`¥${item.amount}`)
                .fontSize(17)
                .fontColor('#EF4444')
            }
            .width('100%')
            .padding(16)
            .borderRadius(16)
            .backgroundColor('#FFFFFF')
            .margin({ bottom: 10 })
          }
        }, (item: CategorySummary) => item.category)
      }
      .width('90%')
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F7FAFF')
  }
}

