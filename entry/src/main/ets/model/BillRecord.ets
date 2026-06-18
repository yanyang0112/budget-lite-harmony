export type BillType = 'income' | 'expense';

export interface BillRecord {
  id: string
  title: string
  amount: number
  type: BillType
  category: string
  date: string
  note: string
}

export const EXPENSE_CATEGORIES: string[] = ['餐饮', '交通', '购物', '住房', '娱乐', '其他'];
export const INCOME_CATEGORIES: string[] = ['工资', '奖金', '兼职', '理财', '其他'];

