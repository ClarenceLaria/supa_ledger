import 'package:flutter/cupertino.dart';
import 'package:supa_ledger/screens/journal_entry_tabs.dart';
import 'package:supa_ledger/widgets/journalentry/journal_entry_header.dart';

class JournalEntry extends StatefulWidget {
  const JournalEntry({super.key});

  @override
  State<JournalEntry> createState() => _JournalEntryState();
}

class _JournalEntryState extends State<JournalEntry> {
  @override
  Widget build(BuildContext context) {
    return Column(children: [JournalEntryHeader(), JournalEntryTabs(),]);
  }
}
