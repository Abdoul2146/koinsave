import 'package:flutter/material.dart';
import '../mock_data.dart';
import '../widgets/widgets.dart';

// 2. Single Transaction Item (Task 2: Recent Transactions)
class TransactionItem extends StatelessWidget {
  final Transaction transaction;
  const TransactionItem({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    // Determine the color for the amount and icon background/color
    final Color amountColor = transaction.isDebit
        ? koinsaveDarkGray
        : koinsaveGreen;
    final Color iconBackgroundColor = transaction.isDebit
        ? Colors.grey.shade100
        : koinsaveGreen.withOpacity(0.1);
    final Color iconColor = transaction.isDebit
        ? koinsaveDarkGray
        : koinsaveGreen;

    return Padding(
      padding: const EdgeInsets.only(bottom: 18.0),
      child: Row(
        children: [
          // Icon/Avatar
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: iconBackgroundColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              transaction.icon == Icons.arrow_upward && transaction.isDebit
                  ? Icons
                        .arrow_upward // Use up arrow for debit
                  : transaction.icon == Icons.arrow_downward &&
                        !transaction.isDebit
                  ? Icons
                        .arrow_downward // Use down arrow for credit
                  : transaction
                        .icon, // Use the specific icon (e.g., shopping cart)
              color: iconColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 15),
          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: koinsaveDarkGray,
                    fontSize: 16,
                  ),
                ),
                Text(
                  transaction.date,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                ),
              ],
            ),
          ),
          // Amount
          Text(
            '${transaction.isDebit ? '-' : '+'}\$${transaction.amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: amountColor,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
