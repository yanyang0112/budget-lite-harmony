export interface BudgetProfile {
  monthlyBudget: number
  currency: string
}

export const DEFAULT_BUDGET_PROFILE: BudgetProfile = {
  monthlyBudget: 3000,
  currency: 'CNY'
};

