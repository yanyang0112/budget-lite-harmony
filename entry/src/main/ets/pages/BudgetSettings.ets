import router from '@ohos.router';
import promptAction from '@ohos.promptAction';
import common from '@ohos.app.ability.common';
import { loadBudgetProfile, saveBudgetProfile } from '../store/BudgetStore';

@Entry
@Component
struct BudgetSettings {
  @State budgetText: string = '3000';

  aboutToAppear(): void {
    this.loadData();
  }

  async loadData(): Promise<void> {
    const context = getContext(this) as common.UIAbilityContext;
    const profile = await loadBudgetProfile(context);
    this.budgetText = `${profile.monthlyBudget}`;
  }

  async save(): Promise<void> {
    const budget = Number(this.budgetText);
    if (!budget || budget < 100 || budget > 100000) {
      promptAction.showToast({ message: '请输入合理预算' });
      return;
    }

    const context = getContext(this) as common.UIAbilityContext;
    await saveBudgetProfile(context, { monthlyBudget: budget, currency: 'CNY' });
    promptAction.showToast({ message: '预算已保存' });
    router.back();
  }

  build() {
    Column() {
      Row() {
        Button('返回')
          .backgroundColor('#E8F0FF')
          .fontColor('#2563EB')
          .onClick(() => router.back())
        Text('月度预算')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 16 })
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 18, bottom: 22 })

      Column() {
        Text('本月预算')
          .fontSize(16)
          .width('100%')
        TextInput({ placeholder: '3000', text: this.budgetText })
          .type(InputType.Number)
          .height(48)
          .margin({ top: 8, bottom: 18 })
          .onChange((value: string) => this.budgetText = value)
        Button('保存预算')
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

