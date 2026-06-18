import preferences from '@ohos.data.preferences';
import common from '@ohos.app.ability.common';
import { BillRecord } from '../model/BillRecord';

const STORE_NAME = 'budget_lite_bill_store';

async function getStore(context: common.UIAbilityContext): Promise<preferences.Preferences> {
  return preferences.getPreferences(context, STORE_NAME);
}

export function formatDate(date: Date): string {
  const year = date.getFullYear();
  const month = `${date.getMonth() + 1}`.padStart(2, '0');
  const day = `${date.getDate()}`.padStart(2, '0');
  return `${year}-${month}-${day}`;
}

export function formatMonth(date: Date): string {
  const year = date.getFullYear();
  const month = `${date.getMonth() + 1}`.padStart(2, '0');
  return `${year}-${month}`;
}

function getMonthKey(date: Date): string {
  return `bills_${date.getMonth() + 1}`;
}

export async function loadBills(context: common.UIAbilityContext, date: Date): Promise<BillRecord[]> {
  const store = await getStore(context);
  const raw = await store.get(getMonthKey(date), '[]') as string;
  try {
    return JSON.parse(raw) as BillRecord[];
  } catch (err) {
    return [];
  }
}

export async function saveBills(context: common.UIAbilityContext, date: Date, bills: BillRecord[]): Promise<void> {
  const store = await getStore(context);
  await store.put(getMonthKey(date), JSON.stringify(bills));
  await store.flush();
}

export async function addBill(context: common.UIAbilityContext, bill: BillRecord): Promise<void> {
  const date = new Date(bill.date);
  const bills = await loadBills(context, date);
  bills.push(bill);
  await saveBills(context, date, bills);
}

export async function updateBill(context: common.UIAbilityContext, bill: BillRecord): Promise<void> {
  const date = new Date(bill.date);
  const bills = await loadBills(context, date);
  const next = bills.map((item: BillRecord) => item.id === bill.id ? bill : item);
  await saveBills(context, date, next);
}

export async function deleteBill(context: common.UIAbilityContext, date: Date, id: string): Promise<void> {
  const bills = await loadBills(context, date);
  bills.filter((item: BillRecord) => item.id !== id);
}

