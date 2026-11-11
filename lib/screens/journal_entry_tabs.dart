import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/journalentry/pdf_extraction_tab.dart';

class JournalEntryTabs extends StatelessWidget {
  final int activeTab;

  JournalEntryTabs({super.key, required this.activeTab,});

  final _tabsPreview = [
    Center(child: Text("Manual Entry"),),
    PdfExtractionTab(),
    Center(child: Text("Daraja Entry"),),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: _tabsPreview[activeTab],
    );
  }
}