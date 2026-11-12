import 'package:flutter/material.dart';
import 'package:supa_ledger/screens/charts_of_accounts.dart';
import 'package:supa_ledger/screens/journal_entry.dart';
import 'package:supa_ledger/widgets/drawer/custom_drawer.dart';
import 'package:supa_ledger/widgets/screen_section_layout.dart';

class EntryPoint extends StatefulWidget {
  const EntryPoint({super.key});

  @override
  State<EntryPoint> createState() => _EntryPointState();
}

class _EntryPointState extends State<EntryPoint> {
  final screens = [
    Center(child: Text("Screen 1"),),
    ChartsOfAccounts(),
    JournalEntry(),
    Center(child: Text("Screen 4"),),
    Center(child: Text("Screen 5"),),
    Center(child: Text("Screen 6"),),
  ];

  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          CustomDrawer(selectedIndex: _selectedIndex, onItemTap: _onItemTapped),
          VerticalDivider(thickness: 1, width: 1,),
          Expanded(
            child: ScreenSectionLayout(activeScreen: screens[_selectedIndex])
          ),
        ],
      ),
    );
  }
}