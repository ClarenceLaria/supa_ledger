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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      drawer: CustomDrawer(),
      body: Center(child: Text("Screen"),),
    );
  }
}