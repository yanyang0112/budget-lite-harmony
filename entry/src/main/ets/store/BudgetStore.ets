import preferences from '@ohos.data.preferences';
import common from '@ohos.app.ability.common';
import { BudgetProfile, DEFAULT_BUDGET_PROFILE } from '../model/BudgetProfile';

const STORE_NAME = 'budget_lite_profile_store';
const PROFILE_KEY = 'budget_profile';

async function getStore(context: common.UIAbilityContext): Promise<preferences.Preferences> {
  return preferences.getPreferences(context, STORE_NAME);
}

export async function loadBudgetProfile(context: common.UIAbilityContext): Promise<BudgetProfile> {
  const store = await getStore(context);
  const raw = await store.get(PROFILE_KEY, '') as string;
  if (!raw) {
    return DEFAULT_BUDGET_PROFILE;
  }

  try {
    return JSON.parse(raw) as BudgetProfile;
  } catch (err) {
    return DEFAULT_BUDGET_PROFILE;
  }
}

export async function saveBudgetProfile(context: common.UIAbilityContext, profile: BudgetProfile): Promise<void> {
  const store = await getStore(context);
  await store.put(PROFILE_KEY, JSON.stringify(profile));
  await store.flush();
}

