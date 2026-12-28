
import 'package:flutter/material.dart';
import 'package:supa_ledger/features/accounting_period/domain/accounting_period.dart';
import 'package:supa_ledger/widgets/accounting_period_popup/period_creation/fiscal_year_details.dart';

class PeriodPreviewPanel extends StatelessWidget {
  final List<AccountingPeriodTable> periods;

  const PeriodPreviewPanel({
    super.key,
    required this.periods,
  });

  String _date(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];

    return '${date.day.toString().padLeft(2, '0')} '
        '${months[date.month - 1]} ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return PeriodFormPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Live Auto-Preview',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              _badge(context, '${periods.length} Periods Ready', true),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                flex: 4,
                child: _heading(context, 'CODE & PERIOD'),
              ),
              Expanded(
                flex: 3,
                child: _heading(context, 'DATE SPAN'),
              ),
              _heading(context, 'STATE'),
            ],
          ),
          const SizedBox(height: 8),
          ...periods.take(4).map(
                (period) => _previewRow(period, context),
              ),
          if (periods.length > 4)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                '+ ${periods.length - 4} more periods through '
                '${_date(periods.last.endDate)}',
                style: theme.textTheme.bodySmall,
              ),
            ),
        ],
      ),
    );
  }

  Widget _previewRow(AccountingPeriodTable period, BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 5),
      padding: const EdgeInsets.all(7),
      color: theme.colorScheme.surfaceContainerLowest,
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Text(
              '${period.periodCode}\n${period.title}',
              style: theme.textTheme.bodySmall,
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              '${_date(period.startDate)}\n'
              '${_date(period.endDate)}',
              style: theme.textTheme.bodySmall,
            ),
          ),
          _badge(
            context,
            period.status.name == 'open' ? 'Open' : period.status.name == 'closed' ? 'Planned' : 'closed',
            period.status.name == 'open' || period.status.name == 'planned',
          ),
        ],
      ),
    );
  }

  Widget _heading(BuildContext context, String value) {
    return Text(
      value,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
        fontWeight: FontWeight.w700,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    );
  }

  Widget _badge(BuildContext context, String label, bool success) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 7,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: success
            ? Colors.green.withValues(alpha: 0.13)
            : theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: success ? Colors.green.shade800 : null,
        ),
      ),
    );
  }
}
