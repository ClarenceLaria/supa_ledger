import 'package:flutter/material.dart';
import 'package:supa_ledger/screens/journal_tabs_navigation.dart';
import 'package:supa_ledger/widgets/journalentry/pdf_extraction_tab.dart';

class JournalEntryTabs extends StatefulWidget {
  const JournalEntryTabs({super.key});

  @override
  State<JournalEntryTabs> createState() => _JournalEntryTabsState();
}

class _JournalEntryTabsState extends State<JournalEntryTabs> {
  int _activeTab = 0;

  final _tabsPreview = [
    Center(child: Text("Manual Entry"),),
    PdfExtractionTab(),
    Center(child: Text("Daraja Entry"),),
  ];

  void onItemTap(int index){
    setState(() {
      _activeTab = index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        JournalTabsNavigation(onItemTap: onItemTap, activeTab: _activeTab,),
        const SizedBox(height: 20,),
        _tabsPreview[_activeTab],
      ],
    );
  }
}