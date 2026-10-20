import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/buttons.dart';

class PopupHeader extends StatelessWidget {
  final String title;
  final String description;
  final String badgeText;
  final Color? bgColor;
  final Color? badgeColor;

  const PopupHeader({
    super.key,
    required this.title,
    required this.description,
    required this.badgeText,
    this.bgColor,
    this.badgeColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onSurfaceColor = Color.fromARGB(255, 248, 249, 255);
    return Container(
      padding: EdgeInsets.all(10),
      color: bgColor ?? theme.colorScheme.surface,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: 20,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Card(
                      color: badgeColor ?? onSurfaceColor,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: theme.colorScheme.secondary, width:0.5),
                        borderRadius: BorderRadiusGeometry.circular(2),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 4),
                        child: Text(
                          badgeText,
                          style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.secondary, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  description,
                  style: TextTheme.of(context).bodySmall,
                ),
              ],
            ),
          ),
          CustomIconButton(icon: Icons.close, toolTipText: "Close Popup", onPressed: () {Navigator.pop(context);},),
        ],
      ),
    );
  }
}
