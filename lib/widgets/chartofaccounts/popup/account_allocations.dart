import 'package:flutter/material.dart';

class AccountAllocations extends StatelessWidget {
  const AccountAllocations({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column (
        children: [
          Row(
            children: [
              Text.rich(
                TextSpan(
                  children: [
                  TextSpan(text: "Account Allocations   ", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  TextSpan(text: "(3 lines active)", style: TextStyle(fontSize: 12,)),
                  ],
                ),
              ),
              Text.rich(
                TextSpan(
                  children: [
                  TextSpan(text: "Currency: ", style: TextStyle(fontSize: 12, )),
                  TextSpan(text: "KES (Kenya Shillings)", style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
          ),
          
        ]
      )
    );
  }
}