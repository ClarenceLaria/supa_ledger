import 'package:flutter/material.dart';

class AccountSubTypeCard extends StatelessWidget {
  final String codeRange;
  final String subTypeName;
  final String description;
  final bool isSelected;
  final VoidCallback onTap;

  const AccountSubTypeCard({
    super.key,
    required this.codeRange,
    required this.subTypeName,
    required this.description,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      child: Container(
        width: MediaQuery.sizeOf(context).width * 0.15,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Color.fromARGB(255, 248, 249, 255),
          border: Border.all(
            color: isSelected ? colors.secondary : Colors.grey.shade700,
            width: isSelected ? 2 : 0.5,
          ),
          borderRadius: BorderRadius.circular(2),
        ),
        child: Stack(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Text(
                  '$codeRange $subTypeName',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    color: isSelected ? Colors.black : Colors.grey.shade700,
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    color: isSelected ? Colors.black : Colors.grey.shade700,
                  ),
                ),
                Text(
                  "Sub-Total Group: KES 2,000,000.00",
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    color: isSelected ? colors.secondary : Colors.grey.shade700,
                  ),
                ),
              ],
            ),
            if (isSelected) ...[
              Positioned(
                top: 0,
                right: 0,
                child: Icon(
                  Icons.check_circle,
                  color: colors.secondary,
                  size: 18,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
