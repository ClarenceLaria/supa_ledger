import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/text_field_widget.dart';

class CustomAppbar extends StatelessWidget {
  const CustomAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(width: 1, color: Colors.grey)),
        color: Colors.white,
      ),
      padding: EdgeInsets.all(20),
      height: 70,
      width: MediaQuery.sizeOf(context).width * 0.8,
      child: Expanded(
        child: Row(
          children: [
            Text("Supa Ledger", style: Theme.of(context).textTheme.titleLarge,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: VerticalDivider(color: Colors.grey,thickness: 1,width: 1,),
            ),
            SizedBox(width: MediaQuery.sizeOf(context).width * 0.2, height: 30, child: TextFieldWidget(hintText: "Search code, name or balance", icon: Icon(Icons.search_outlined, size: 16,)))
          ],
        ),
      ),
    );
  }
}