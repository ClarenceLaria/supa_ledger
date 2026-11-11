import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/buttons.dart';
import 'package:supa_ledger/widgets/journalentry/pdf_selector_box.dart';
import 'package:supa_ledger/widgets/journalentry/table_checkbox.dart';
import 'package:supa_ledger/widgets/text_field_widget.dart';

class PdfStatementSelector extends StatefulWidget {
  const PdfStatementSelector({super.key});

  @override
  State<PdfStatementSelector> createState() => _PdfStatementSelectorState();
}

class _PdfStatementSelectorState extends State<PdfStatementSelector> {
  final TextEditingController _passwordController = TextEditingController();
  bool _isObscured = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey, width: 1),
        borderRadius: BorderRadius.circular(2),
      ),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox.square(
                dimension: 50,
                child: ColoredBox(
                  color: theme.colorScheme.surface,
                  child: Center(
                    child: Icon(
                      Icons.lock_open_outlined,
                      color: theme.colorScheme.secondary,
                    ),
                  ),
                ),
              ),
              Column(
                children: [
                  Text(
                    "Stage B: Parsed M-Pesa Review Table",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    "Decrypt encrypted official statements issued by Safaricom PLC for automated ledger reconsiliation.",
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
              Container(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(2),
                ),
                padding: EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                child: Row(
                  children: [
                    Icon(Icons.security_outlined, size: 20),
                    const SizedBox(width: 20),
                    Text("Showing 6 of 94", style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
            ],
          ),
          Divider(),
          Row(
            children: [
              PdfSelectorBox(),
              const SizedBox(width: 20,),
              Card(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text("Statement Encryption Password", style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),),
                        Text("Safaricom issued PIN", style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),),
                      ],
                    ),
                    TextField(
                      controller: _passwordController,
                      obscureText: _isObscured,
                      decoration: InputDecoration(
                        labelText: 'Enter Password',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.key_outlined),
                        suffix: IconButton(onPressed: (){
                          setState(() {
                            _isObscured = !_isObscured;
                          });
                        }, icon: Icon(_isObscured ? Icons.remove_red_eye_outlined : Icons.visibility_off_outlined))
                      ),
                    ),
                    Text("Password stored securely in volatile session memory only", style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),),
                  ],
                ),
              ),
              Row(
                children: [
                  TableCheckbox(isChecked: true,),
                  Text("Auto-map narration to Charts of Accounts "),
                  Spacer(),
                  CustomFilledButton(btnText: "Parse Transactions", icon: Icons.storage_outlined,)
                ],
              )
            ],
          ),
          Card(
            child: Column(
              children: [
                Row(
                  children: [
                    Text.rich(
                      TextSpan(
                        children:[ 
                          TextSpan(text: "● ", style: TextStyle(color: theme.colorScheme.secondary)),
                          TextSpan(text: "94 ", style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),),
                          TextSpan(text: "Transactions Extracted", style: theme.textTheme.bodySmall,),
                        ], 
                      ),
                    ),
                    VerticalDivider(),
                    Text.rich(
                      TextSpan(
                        children:[ 
                          TextSpan(text: "Total Inflow ", style: theme.textTheme.bodySmall,),
                          TextSpan(text: "+ KES 482,000.00", style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700, color: theme.colorScheme.secondary),),
                        ], 
                      ),
                    ),
                    VerticalDivider(),
                    Text.rich(
                      TextSpan(
                        children:[ 
                          TextSpan(text: "Total Outflow ", style: theme.textTheme.bodySmall,),
                          TextSpan(text: "- KES 124,000.00", style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700, color: theme.colorScheme.error),),
                        ], 
                      ),
                    ),
                    VerticalDivider(),
                    
                  ]
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
