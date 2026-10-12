import 'package:flutter/material.dart';

class EntryOptionsButtons extends StatefulWidget {
  final bool showButtonLabels;

  const EntryOptionsButtons({super.key, required this.showButtonLabels});

  @override
  State<EntryOptionsButtons> createState() => _EntryOptionsButtonsState();
}

class _EntryOptionsButtonsState extends State<EntryOptionsButtons> {
  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 20,
      children: [
        if (widget.showButtonLabels)
          OutlinedButton(
            onPressed: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.sync_outlined),
                SizedBox(width: 10),
                Text("Sync Daraja"),
              ],
            ),
          )
        else
          IconButton(
            tooltip: "Sync Daraja",
            onPressed: () {},
            icon: Icon(Icons.sync_outlined),
          ),

        if (widget.showButtonLabels)
          ElevatedButton(
            onPressed: () {},
            child: Row(
              children: [
                Icon(Icons.add),
                SizedBox(width: 10),
                Text("New Manual Entry"),
              ],
            ),
          )
        else
          IconButton(
            tooltip: "New Manual Entry",
            onPressed: () {},
            icon: Icon(Icons.add),
          ),
      ],
    );
  }
}
