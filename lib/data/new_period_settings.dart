class SettingItem {
  final String title;
  final String description;
  final bool value;
  final String key;

  const SettingItem({
    required this.title,
    required this.description,
    required this.value,
    required this.key,
  });
}

final List<SettingItem> accountingPeriodSettings = [
  SettingItem(
    key: 'autoSyncMpesaTimestamps',
    title: 'Auto-Sync Safaricom M-Pesa Till & Paybill Timestamps',
    description:
        'Incoming Daraja Webhooks timestamped between start and end will immediately bind to this fiscal partition.',
    value: true,
  ),
  SettingItem(
    key: 'requireDualAdminSignOff',
    title: 'Require Dual Admin Sign-off for Backdating Entries',
    description:
        'Any general journal adjustment posted with an anterior date mandates two partner-level authorizations.',
    value: true,
  ),
  SettingItem(
    key: 'automatedForeignCurrencyRevaluation',
    title: 'Automated Foreign Currency Revaluation on Close',
    description:
        'Executes FX translation gain/loss vouchers against Central Bank of Kenya (CBK) reference rates.',
    value: true,
  ),
  SettingItem(
    key: 'allowNegativeInventoryValuation',
    title: 'Allow Negative Inventory Valuation in Period',
    description:
        'Permits interim negative stock balance postings during rapid replenishment cycles.',
    value: false,
  ),
];