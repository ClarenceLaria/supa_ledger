import 'package:flutter/material.dart';

class StatutoryLedgerMatch extends StatelessWidget {
  const StatutoryLedgerMatch({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SizedBox(
      width: MediaQuery.sizeOf(context).width * 0.1,
      child: Card(
        shape: Border.all(color: Colors.black, width: 0.5),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 20,
                height: 20,
                child: Icon(
                    Icons.verified_user_outlined,
                    color: colors.secondary,
                  ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: MediaQuery.sizeOf(context).width * 0.14,
                    child: Text(
                      "Statutory Ledger Match",
                      softWrap: true,
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                  SizedBox(
                    width: MediaQuery.sizeOf(context).width * 0.14,
                    child: Text(
                      "KES 1,248,000",
                      softWrap: true,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
