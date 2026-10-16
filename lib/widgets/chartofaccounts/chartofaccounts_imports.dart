import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/buttons.dart';

class ChartofaccountsImports extends StatelessWidget {
  const ChartofaccountsImports({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        debugPrint("Width $width");


        final showButtonLabels = width >= 300;
        return Row(
          children: [
            if (showButtonLabels) ...[
            CustomOutlinedButton(btnText: "Excel", icon: Icons.table_view_outlined, ),
            CustomOutlinedButton(btnText: "CSV", icon: Icons.description_outlined, ),
            CustomOutlinedButton(btnText: "PDF", icon: Icons.picture_as_pdf_outlined, ),
            ] else ... [
            Container(color: Colors.white,child: CustomIconButton(icon: Icons.table_view_outlined, toolTipText: "Import Excel", onPressed: () {},),),
            Container(color: Colors.white,child: CustomIconButton(icon: Icons.description_outlined, toolTipText: "Import CSV", onPressed: () {},)),
            Container(color: Colors.white,child: CustomIconButton(icon: Icons.picture_as_pdf_outlined, toolTipText: "Import PDF", onPressed: () {},)),
          ]
          ],
        );
      }
    );
  }
}