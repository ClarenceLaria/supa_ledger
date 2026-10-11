import 'package:flutter/material.dart';

class CustomDrawerHeader extends StatelessWidget {
  const CustomDrawerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final secondary = Theme.of(context).colorScheme.secondary;
    final textTheme = Theme.of(context).textTheme;
    return Container(
      alignment: Alignment.center,
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(4),
            ),
            padding: EdgeInsets.all(4),
            child: Text(
              "PD",
              style: TextStyle(
                color: secondary,
                fontSize: textTheme.titleLarge?.fontSize,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Psalms Degi", style: textTheme.titleLarge),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                spacing: 4,
                children: [
                  Text("P031234567Z", style: textTheme.bodySmall),
                  Text("•"),
                  Text(
                    "Active",
                    style: TextStyle(
                      color: secondary,
                      fontSize: textTheme.bodySmall?.fontSize,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
