import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/drawer/custom_drawer_header.dart';
import 'package:supa_ledger/widgets/drawer/drawer_navigation.dart';

class CustomDrawer extends StatefulWidget {
  final int selectedIndex;
  final Function(int) onItemTap;

  const CustomDrawer({
    super.key,
    required this.selectedIndex,
    required this.onItemTap,
  });

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width * 0.2;
    return Container(
      width: screenWidth,
      padding: const EdgeInsets.all(16.0),
      color: Colors.white,
      child: Column(
        children: [
          CustomDrawerHeader(),
          Divider(),
          DrawerNavigation(onItemTap: widget.onItemTap, selectedIndex: widget.selectedIndex,),
        ],
      ),
    );
  }
}
