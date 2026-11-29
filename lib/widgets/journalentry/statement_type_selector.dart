import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/view_models/mpesa_import_view_model.dart';
import 'package:supa_ledger/widgets/journalentry/parsed_transaction_tbl/global_account_selector.dart';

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
    return Consumer<MpesaImportViewModel>(
      builder: (context, provider, child) {
        final selected = items.where((item) => item.value == provider.statementType,).firstOrNull;
        return Container(
          decoration:BoxDecoration(
            color: theme.colorScheme.surface,
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadiusGeometry.circular(2),
          ),
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text.rich(
                    TextSpan(children: [
                      WidgetSpan(child: Icon(Icons.category_outlined, color: theme.colorScheme.secondary,),),
                      TextSpan(text: '  Statement Type ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                      TextSpan(text: '(Select M-Pesa account clasification)', style: TextStyle(fontSize: 12)),
                    ])
                  ),
                  Skeletonizer(
                    enabled: selected==null,
                    effect: ShimmerEffect(
                      baseColor: Colors.grey.shade300,
                      highlightColor: Colors.grey.shade100,
                      duration: const Duration(seconds: 1)
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey, ),
                          borderRadius: BorderRadius.circular(2),
                          color: Colors.white,
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                      child: Text.rich(
                        TextSpan(children: [
                          TextSpan(text: '● ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: theme.colorScheme.secondary)),
                          TextSpan(text: 'Selected: ', style: TextStyle(fontSize: 12)),
                          TextSpan(text: '${selected?.title} • ', style: TextStyle(fontSize: 12,fontWeight: FontWeight.w700)),
                          if(provider.globalExtractionAccount != null) TextSpan(text: 'Auto-maps to ${provider.globalExtractionAccount?.name}', style: TextStyle(fontSize: 12,)),
                        ])
                      ),
                    ),
                  )
                ],
              ),
              const SizedBox(height: 10,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(items.length, ((index) {
                  final item = items[index];
                  final isSelected = provider.statementType == item.value;
                  return GestureDetector(
                    onTap: (){provider.setStatementType(item.value);},
                    child: Container(
                      width: 215,
                      decoration: BoxDecoration(
                        border: Border.all(width: isSelected ? 2 : 1,color: isSelected ? theme.colorScheme.secondary : Colors.grey, ),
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
                              border: Border.all(width: 1.5, color: isSelected ? theme.colorScheme.secondary : Colors.grey),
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
                    ),
                  );
                }),
              ),
              ),
              const SizedBox(height: 10),
              GlobalHoldingLedgerAccount(),
            ],
          ),
        );
      }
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