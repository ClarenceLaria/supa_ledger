import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/custom_drawer.dart';

class EntryPoint extends StatefulWidget {
  const EntryPoint({super.key});

  @override
  State<EntryPoint> createState() => _EntryPointState();
}

class _EntryPointState extends State<EntryPoint> {
  final screens = [
    Center(child: Text("Screen 1"),),
    Center(child: Text("Screen 2"),),
    Center(child: Text("Screen 3"),),
    Center(child: Text("Screen 4"),),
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
      appBar: AppBar(),
      drawer: CustomDrawer(selectedIndex: _selectedIndex, onItemTap: _onItemTapped),
      body: Center(child: screens[_selectedIndex],),
    );
  }
}