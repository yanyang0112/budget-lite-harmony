import router from '@ohos.router';
import promptAction from '@ohos.promptAction';
import common from '@ohos.app.ability.common';
import { BillRecord, BillType, EXPENSE_CATEGORIES, INCOME_CATEGORIES } from '../model/BillRecord';
import { addBill, formatDate } from '../store/BillStore';

@Entry
@Component
struct AddBill {
  @State title: string = '';
  @State amountText: string = '';
  @State type: BillType = 'expense';
  @State category: string = '餐饮';
  @State note: string = '';

  async save(): Promise<void> {
    const amount = Number(this.amountText);
    if (this.title.length > 40) {
      promptAction.showToast({ message: '标题太长' });
      return;
    }

    const bill: BillRecord = {
      id: `${Date.now()}`,
      title: this.title,
      amount: amount,
      type: this.type,
      category: this.category,
      date: formatDate(new Date()),
      note: this.note
    };

    const context = getContext(this) as common.UIAbilityContext;
    await addBill(context, bill);
    promptAction.showToast({ message: '已保存' });
    router.back();
  }

  @Builder
  buildCategoryButtons(categories: string[]) {
    Row() {
      ForEach(categories, (name: string) => {
        Button(name)
          .fontSize(13)
          .fontColor(this.category === name ? '#FFFFFF' : '#2563EB')
          .backgroundColor(this.category === name ? '#2563EB' : '#E8F0FF')
          .margin({ right: 8, bottom: 8 })
          .onClick(() => this.category = name)
      })
    }
    .width('100%')
  }

  build() {
    Column() {
      Row() {
        Button('返回')
          .backgroundColor('#E8F0FF')
          .fontColor('#2563EB')
          .onClick(() => router.back())
        Text('新增账单')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 16 })
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 18, bottom: 22 })

      Column() {
        TextInput({ placeholder: '账单标题，例如 午餐', text: this.title })
          .height(48)
          .margin({ bottom: 12 })
          .onChange((value: string) => this.title = value)

        TextInput({ placeholder: '金额，例如 25', text: this.amountText })
          .type(InputType.Number)
          .height(48)
          .margin({ bottom: 14 })
          .onChange((value: string) => this.amountText = value)

        Row() {
          Button('支出')
            .layoutWeight(1)
            .height(44)
            .fontColor(this.type === 'expense' ? '#FFFFFF' : '#2563EB')
            .backgroundColor(this.type === 'expense' ? '#2563EB' : '#E8F0FF')
            .onClick(() => {
              this.type = 'expense';
              this.category = '餐饮';
            })
          Button('收入')
            .layoutWeight(1)
            .height(44)
            .margin({ left: 10 })
            .fontColor(this.type === 'income' ? '#FFFFFF' : '#2563EB')
            .backgroundColor(this.type === 'income' ? '#2563EB' : '#E8F0FF')
            .onClick(() => {
              this.type = 'income';
              this.category = '工资';
            })
        }
        .width('100%')
        .margin({ bottom: 14 })

        Text('分类')
          .fontSize(15)
          .width('100%')
          .margin({ bottom: 8 })
        if (this.type === 'expense') {
          this.buildCategoryButtons(EXPENSE_CATEGORIES)
        } else {
          this.buildCategoryButtons(INCOME_CATEGORIES)
        }

        TextInput({ placeholder: '备注，可选', text: this.note })
          .height(48)
          .margin({ top: 8, bottom: 22 })
          .onChange((value: string) => this.note = value)

        Button('保存账单')
          .width('100%')
          .height(50)
          .backgroundColor('#111827')
          .fontColor('#FFFFFF')
          .onClick(() => this.save())
      }
      .width('90%')
      .padding(20)
      .borderRadius(20)
      .backgroundColor('#FFFFFF')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F7FAFF')
  }
}
