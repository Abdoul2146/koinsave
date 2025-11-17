import 'package:flutter/material.dart';

// --- Mock Data (Task 2: Recent transactions) ---
class Transaction {
  final String title;
  final String date;
  final double amount;
  final IconData icon;
  final bool isDebit;

  Transaction({
    required this.title,
    required this.date,
    required this.amount,
    required this.icon,
    required this.isDebit,
  });
}

final List<Transaction> mockTransactions = [
  Transaction(
    title: 'Spotify Subscription',
    date: '28 Oct, 2023',
    amount: 9.99,
    icon: Icons.arrow_upward,
    isDebit: true,
  ),
  Transaction(
    title: 'Deposit from Bank',
    date: '27 Oct, 2023',
    amount: 500.00,
    icon: Icons.arrow_downward,
    isDebit: false,
  ),
  Transaction(
    title: 'Sent to Anna',
    date: '26 Oct, 2023',
    amount: 150.00,
    icon: Icons.arrow_upward,
    isDebit: true,
  ),
  Transaction(
    title: 'Amazon Purchase',
    date: '25 Oct, 2023',
    amount: 42.50,
    icon: Icons.shopping_cart_outlined,
    isDebit: true,
  ),
  Transaction(
    title: 'Received from Mark',
    date: '24 Oct, 2023',
    amount: 75.00,
    icon: Icons.arrow_downward,
    isDebit: false,
  ),
];
