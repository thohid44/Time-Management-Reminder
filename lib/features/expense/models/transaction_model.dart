import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

enum TransactionType { income, expense }

class Transaction {
  const Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String title;
  final double amount;
  final TransactionType type;
  final String category;
  final DateTime date;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  bool get isIncome => type == TransactionType.income;
  bool get isExpense => type == TransactionType.expense;

  String get formattedAmount {
    final prefix = isIncome ? '+' : '-';
    return '$prefix\$${amount.toStringAsFixed(2)}';
  }

  String get formattedDate => DateFormat('MMM d, yyyy').format(date);

  Transaction copyWith({
    String? id,
    String? title,
    double? amount,
    TransactionType? type,
    String? category,
    DateTime? date,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Transaction(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      category: category ?? this.category,
      date: date ?? this.date,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class CategoryTotal {
  const CategoryTotal({
    required this.category,
    required this.amount,
    required this.color,
  });

  final String category;
  final double amount;
  final Color color;
}

class MonthlySummary {
  const MonthlySummary({
    required this.year,
    required this.month,
    required this.income,
    required this.expense,
  });

  final int year;
  final int month;
  final double income;
  final double expense;

  double get balance => income - expense;
}

abstract final class TransactionConstants {
  static const currency = '\$';

  static const expenseCategories = [
    'Food',
    'Transport',
    'Shopping',
    'Bills',
    'Entertainment',
    'Health',
    'Other',
  ];

  static const incomeCategories = [
    'Salary',
    'Freelance',
    'Investment',
    'Other',
  ];

  static Color categoryColor(String category) {
    switch (category) {
      case 'Food':
        return const Color(0xFFF59E0B);
      case 'Transport':
        return const Color(0xFF6366F1);
      case 'Shopping':
        return const Color(0xFFEC4899);
      case 'Bills':
        return const Color(0xFFEF4444);
      case 'Entertainment':
        return const Color(0xFF8B5CF6);
      case 'Health':
        return const Color(0xFF14B8A6);
      case 'Salary':
        return const Color(0xFF22C55E);
      case 'Freelance':
        return const Color(0xFF4F46E5);
      case 'Investment':
        return const Color(0xFF0EA5E9);
      default:
        return const Color(0xFF94A3B8);
    }
  }
}
