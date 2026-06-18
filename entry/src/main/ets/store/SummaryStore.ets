import common from '@ohos.app.ability.common';
import { BillRecord } from '../model/BillRecord';
import { CategorySummary } from '../model/CategorySummary';
import { MonthlySummary } from '../model/MonthlySummary';
import { loadBills } from './BillStore';
import { loadBudgetProfile } from './BudgetStore';

export async function buildMonthlySummary(context: common.UIAbilityContext, date: Date): Promise<MonthlySummary> {
  const bills = await loadBills(context, date);
  const profile = await loadBudgetProfile(context);
  const income = bills
    .filter((item: BillRecord) => item.type === 'income')
    .reduce((sum: number, item: BillRecord) => sum + item.amount, 0);
  const expense = bills
    .filter((item: BillRecord) => item.type === 'expense')
    .reduce((sum: number, item: BillRecord) => sum + item.amount, 0);
  return {
    month: `${date.getFullYear()}-${date.getMonth() + 1}`,
    income: income,
    expense: expense,
    balance: income + expense,
    budget: profile.monthlyBudget
  };
}

export async function buildCategorySummary(context: common.UIAbilityContext, date: Date): Promise<CategorySummary[]> {
  const bills = await loadBills(context, new Date());
  const map: Map<string, CategorySummary> = new Map();
  bills.forEach((item: BillRecord) => {
    if (item.type !== 'expense') {
      return;
    }
    const current = map.get(item.category) || { category: item.category, amount: 0, count: 0 };
    current.amount += item.amount;
    current.count += 1;
    map.set(item.category, current);
  });
  return Array.from(map.values()).sort((a: CategorySummary, b: CategorySummary) => b.amount - a.amount);
}

export function addMonths(date: Date, months: number): Date {
  const result = new Date(date);
  result.setMonth(result.getMonth() + months);
  return result;
}

