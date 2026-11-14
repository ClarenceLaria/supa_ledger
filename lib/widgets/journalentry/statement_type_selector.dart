import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class StatementTypeSelector extends StatelessWidget {
  const StatementTypeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final List<StatementType> items = [
      StatementType(icon: Icons.phone_iphone_sharp, subTitle: "Personal M-Pesa", title: "Phone No.", value: "phone"),
      StatementType(icon: Icons.phone_iphone_sharp, subTitle: "MSME Direct Wallet", title: "Pochi la Biashara", value: "pochi"),
      StatementType(icon: Icons.phone_iphone_sharp, subTitle: "Merchant Till #765553", title: "Buy Goods Till No.", value: "till"),
      StatementType(icon: Icons.phone_iphone_sharp, subTitle: "Business Paybill #111111", title: "Paybill No.", value: "paybill"),
    ];
    final theme = Theme.of(context);
    return Container(
      decoration:BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadiusGeometry.circular(2),
      ),
      padding: EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(items.length, ((index) {
          final item = items[index];
          // final isSelected = provider.statementType == item.title;
          return Container(
            width: 215,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey, ),
              borderRadius: BorderRadius.circular(2),
              color: Colors.white,
            ),
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration:BoxDecoration(
                    color: theme.colorScheme.surface,
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadiusGeometry.circular(2),
                  ),
                  child: Center(
                    child: Icon(
                      item.icon,
                      size: 22,
                      color: Colors.black54,
                    ),
                  ),
                ),
                const SizedBox(width: 10,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.title, style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),),
                    Text(item.subTitle, style: theme.textTheme.bodySmall,),
                  ],
                )
              ],
            ),
          );
        }),
      ),
      ),
    );
  }
}
class StatementType{
  final IconData icon;
  final String title;
  final String subTitle;
  final String value;

  const StatementType({
    required this.icon,
    required this.subTitle,
    required this.title,
    required this.value,
  });
}