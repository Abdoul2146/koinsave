import 'package:flutter/material.dart';
import '../widgets/widgets.dart';

class UserBalanceCard extends StatelessWidget {
  final bool balanceHidden;
  final VoidCallback onToggleBalance;
  final bool showActions;
  const UserBalanceCard({
    Key? key,
    required this.balanceHidden,
    required this.onToggleBalance,
    this.showActions = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cardContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Total Balance',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
            ),
            IconButton(
              icon: Icon(
                balanceHidden
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: koinsaveDarkGray,
              ),
              onPressed: onToggleBalance,
              tooltip: balanceHidden ? 'Show Balance' : 'Hide Balance',
            ),
          ],
        ),
        const SizedBox(height: 5),
        Text(
          balanceHidden ? '••••••••' : '\$12,850.75',
          style: const TextStyle(
            color: koinsaveDarkGray,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        if (showActions)
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.add, color: koinsaveGreen),
                    label: Text(
                      'Add Money',
                      style: TextStyle(
                        color: koinsaveGreen,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: koinsaveAccentGreen.withOpacity(0.3),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.upload_outlined, color: koinsaveGreen),
                    label: Text(
                      'Withdraw',
                      style: TextStyle(
                        color: koinsaveGreen,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: koinsaveAccentGreen.withOpacity(0.3),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
      ],
    );

    if (showActions) {
      // Mobile: show buttons inline
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 20.0),
        padding: const EdgeInsets.all(24.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15.0),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.15),
              spreadRadius: 2,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: cardContent,
      );
    } else {
      // Desktop: stack buttons at bottom right
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 20.0),
        padding: const EdgeInsets.all(24.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15.0),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.15),
              spreadRadius: 2,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Main content
            Padding(
              padding: const EdgeInsets.only(
                bottom: 70,
              ), // leave space for buttons
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Balance',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 14,
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          balanceHidden
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: koinsaveDarkGray,
                        ),
                        onPressed: onToggleBalance,
                        tooltip: balanceHidden
                            ? 'Show Balance'
                            : 'Hide Balance',
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    balanceHidden ? '••••••••' : '\$12,850.75',
                    style: const TextStyle(
                      color: koinsaveDarkGray,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            // Positioned buttons
            Positioned(
              bottom: 0,
              right: 0,
              child: Row(
                children: [
                  SizedBox(
                    width: 160,
                    height: 48,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: Icon(Icons.add, color: koinsaveGreen),
                      label: Text(
                        'Add Money',
                        style: TextStyle(
                          color: koinsaveGreen,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: koinsaveAccentGreen.withOpacity(0.3),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  SizedBox(
                    width: 160,
                    height: 48,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: Icon(Icons.upload_outlined, color: koinsaveGreen),
                      label: Text(
                        'Withdraw',
                        style: TextStyle(
                          color: koinsaveGreen,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: koinsaveAccentGreen.withOpacity(0.3),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }
  }
}
