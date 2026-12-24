
import 'package:flutter/material.dart';
import 'package:supa_ledger/core/database/tables/accounting_period.dart';
import 'package:supa_ledger/features/accounting_period/domain/accounting_period.dart';

// Import your AccountingPeriodTable and AccountingPeriodStatus
// from their actual model location.

class SingleCustomPeriodTab extends StatefulWidget {
  final ValueChanged<AccountingPeriodTable>? onCreate;

  const SingleCustomPeriodTab({
    super.key,
    this.onCreate,
  });

  @override
  State<SingleCustomPeriodTab> createState() =>
      _SingleCustomPeriodTabState();
}

class _SingleCustomPeriodTabState
    extends State<SingleCustomPeriodTab> {
  final titleController = TextEditingController();

  DateTime startDate = DateTime(2025, 1, 1);
  DateTime endDate = DateTime(2025, 1, 31);

  bool autoOpen = false;

  @override
  void dispose() {
    titleController.dispose();
    super.dispose();
  }

  Future<void> _pickDate({
    required DateTime initialDate,
    required ValueChanged<DateTime> onSelected,
  }) async {
    final date = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      setState(() => onSelected(date));
    }
  }

  void _createPeriod() {
    final title = titleController.text.trim();

    if (title.isEmpty) {
      _showMessage('Enter the period title.');
      return;
    }

    if (startDate.isAfter(endDate)) {
      _showMessage('Start date cannot be after end date.');
      return;
    }

    widget.onCreate?.call(
      AccountingPeriodTable(
        id: 0,
        title: title,
        startDate: startDate,
        endDate: endDate,
        createdAt: DateTime.now(),
        status: autoOpen
            ? AccountingPeriodStatus.open
            : AccountingPeriodStatus.planned,
        isOpeningPeriod: false,
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Add Single Custom Period',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              'Manually define an accounting period.',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 20),

            _label('PERIOD TITLE'),
            _textField(
              controller: titleController,
              hint: 'e.g. January 2025',
            ),

            const SizedBox(height: 14),

            _label('PERIOD START DATE'),
            _dateField(
              startDate,
              () => _pickDate(
                initialDate: startDate,
                onSelected: (date) => startDate = date,
              ),
            ),

            const SizedBox(height: 14),

            _label('PERIOD END DATE'),
            _dateField(
              endDate,
              () => _pickDate(
                initialDate: endDate,
                onSelected: (date) => endDate = date,
              ),
            ),

            const SizedBox(height: 14),

            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              value: autoOpen,
              onChanged: (value) {
                setState(() => autoOpen = value ?? false);
              },
              title: const Text(
                'Open this period after creation',
              ),
              controlAffinity: ListTileControlAffinity.leading,
            ),

            const SizedBox(height: 18),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _clearForm,
                    child: const Text('Clear'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _createPeriod,
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Create Period'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _clearForm() {
    titleController.clear();

    setState(() {
      startDate = DateTime(2025, 1, 1);
      endDate = DateTime(2025, 1, 31);
      autoOpen = false;
    });
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _textField({
    required TextEditingController controller,
    required String hint,
  }) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        isDense: true,
        border: const OutlineInputBorder(
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _dateField(DateTime date, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: InputDecorator(
        decoration: const InputDecoration(
          filled: true,
          isDense: true,
          suffixIcon: Icon(Icons.calendar_today, size: 16),
          border: OutlineInputBorder(
            borderSide: BorderSide.none,
          ),
        ),
        child: Text(
          '${date.day.toString().padLeft(2, '0')}/'
          '${date.month.toString().padLeft(2, '0')}/'
          '${date.year}',
        ),
      ),
    );
  }
}
