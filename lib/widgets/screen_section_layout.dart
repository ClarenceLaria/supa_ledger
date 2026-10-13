import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/appbar/custom_appbar.dart';

class ScreenSectionLayout extends StatelessWidget {
  final Widget activeScreen;

  const ScreenSectionLayout({super.key, required this.activeScreen});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.surface,
      width: MediaQuery.sizeOf(context).width * 0.8,
      child: Column(
        children: [
          CustomAppbar(),
          SizedBox(height: MediaQuery.sizeOf(context).height * 0.89, child: Center(child: activeScreen)),
        ],
      ),
    );
  }
}
