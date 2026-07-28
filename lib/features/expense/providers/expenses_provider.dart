import 'dart:async';

import 'package:flutter/material.dart';
import 'package:note_alarm_app/features/expense/data/transaction_repository.dart';
import 'package:note_alarm_app/features/expense/models/transaction_model.dart';
import 'package:uuid/uuid.dart';

class ExpensesProvider extends ChangeNotifier {
  ExpensesProvider({
    List<Transaction>? initialTransactions,
    TransactionRepository? repository,
  }) : _repository = repository {
    if (initialTransactions != null) {
      _transactions.addAll(initialTransactions);
    } else if (repository == null) {
      _transactions.addAll(_seedTransactions);
    }
  }

  static const _uuid = Uuid();

  final TransactionRepository? _repository;
  final List<Transaction> _transactions = [];
  String? _categoryFilter;
  TransactionType? _typeFilter;
  String _searchQuery = '';
  String? _errorMessage;

  String get currency => TransactionConstants.currency;
  String? get categoryFilter => _categoryFilter;
  TransactionType? get typeFilter => _typeFilter;
  String get searchQuery => _searchQuery;
  String? get errorMessage => _errorMessage;

  Future<void> load() async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.getAll();
    result.when(
      success: (items) {
        _transactions
          ..clear()
          ..addAll(items);
        notifyListeners();
      },
      failure: (failure) {
        _errorMessage = failure.message;
        notifyListeners();
      },
    );
  }

  List<Transaction> get searchableTransactions =>
      List<Transaction>.unmodifiable(_transactions);

  List<Transaction> get transactions {
    var result = List<Transaction>.from(_transactions);
    if (_categoryFilter != null) {
      result = result.where((t) => t.category == _categoryFilter).toList();
    }
    if (_typeFilter != null) {
      result = result.where((t) => t.type == _typeFilter).toList();
    }
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      result = result.where((t) {
        return t.title.toLowerCase().contains(q) ||
            t.category.toLowerCase().contains(q);
      }).toList();
    }
    result.sort((a, b) => b.date.compareTo(a.date));
    return result;
  }

  List<Transaction> get recentTransactions => transactions.take(8).toList();

  double get totalIncome => _transactions
      .where((t) => t.isIncome)
      .fold(0, (sum, t) => sum + t.amount);

  double get totalExpense => _transactions
      .where((t) => t.isExpense)
      .fold(0, (sum, t) => sum + t.amount);

  double get balance => totalIncome - totalExpense;

  MonthlySummary monthlySummary({DateTime? month}) {
    final ref = month ?? DateTime.now();
    final items = _transactions.where(
      (t) => t.date.year == ref.year && t.date.month == ref.month,
    );
    final income = items
        .where((t) => t.isIncome)
        .fold<double>(0, (sum, t) => sum + t.amount);
    final expense = items
        .where((t) => t.isExpense)
        .fold<double>(0, (sum, t) => sum + t.amount);
    return MonthlySummary(
      year: ref.year,
      month: ref.month,
      income: income,
      expense: expense,
    );
  }

  List<CategoryTotal> get expenseCategoryBreakdown {
    final totals = <String, double>{};
    for (final t in _transactions.where((t) => t.isExpense)) {
      totals[t.category] = (totals[t.category] ?? 0) + t.amount;
    }
    return totals.entries
        .map(
          (e) => CategoryTotal(
            category: e.key,
            amount: e.value,
            color: TransactionConstants.categoryColor(e.key),
          ),
        )
        .toList()
      ..sort((a, b) => b.amount.compareTo(a.amount));
  }

  Transaction? getById(String id) {
    try {
      return _transactions.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }

  void setCategoryFilter(String? category) {
    _categoryFilter = category;
    notifyListeners();
  }

  void setTypeFilter(TransactionType? type) {
    _typeFilter = type;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Transaction addTransaction(Transaction transaction) {
    _transactions.insert(0, transaction);
    notifyListeners();
    unawaited(_persist(transaction));
    return transaction;
  }

  Transaction createTransaction({
    required String title,
    required double amount,
    required TransactionType type,
    required String category,
    required DateTime date,
  }) {
    final now = DateTime.now();
    return addTransaction(
      Transaction(
        id: _uuid.v4(),
        title: title,
        amount: amount,
        type: type,
        category: category,
        date: date,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  void updateTransaction(Transaction transaction) {
    final index = _transactions.indexWhere((t) => t.id == transaction.id);
    if (index == -1) return;
    final updated = transaction.copyWith(updatedAt: DateTime.now());
    _transactions[index] = updated;
    notifyListeners();
    unawaited(_persist(updated));
  }

  void deleteTransaction(String id) {
    _transactions.removeWhere((t) => t.id == id);
    notifyListeners();
    unawaited(_deletePersisted(id));
  }

  Future<void> _persist(Transaction tx) async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.upsert(tx);
    result.when(
      success: (_) {},
      failure: (failure) {
        _errorMessage = failure.message;
        notifyListeners();
      },
    );
  }

  Future<void> _deletePersisted(String id) async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.delete(id);
    result.when(
      success: (_) {},
      failure: (failure) {
        _errorMessage = failure.message;
        notifyListeners();
      },
    );
  }

  static DateTime _at(int dayOffset) {
    final now = DateTime.now();
    final base = DateTime(now.year, now.month, now.day);
    return base.add(Duration(days: dayOffset));
  }

  static final List<Transaction> _seedTransactions = [
    Transaction(
      id: 'tx-1',
      title: 'Monthly Salary',
      amount: 3500,
      type: TransactionType.income,
      category: 'Salary',
      date: _at(-2),
      createdAt: _at(-2),
      updatedAt: _at(-2),
    ),
    Transaction(
      id: 'tx-2',
      title: 'Freelance Project',
      amount: 1000,
      type: TransactionType.income,
      category: 'Freelance',
      date: _at(-5),
      createdAt: _at(-5),
      updatedAt: _at(-5),
    ),
    Transaction(
      id: 'tx-3',
      title: 'Grocery Store',
      amount: 85.50,
      type: TransactionType.expense,
      category: 'Food',
      date: _at(0),
      createdAt: _at(0),
      updatedAt: _at(0),
    ),
    Transaction(
      id: 'tx-4',
      title: 'Electric Bill',
      amount: 120,
      type: TransactionType.expense,
      category: 'Bills',
      date: _at(-1),
      createdAt: _at(-1),
      updatedAt: _at(-1),
    ),
    Transaction(
      id: 'tx-5',
      title: 'Uber Ride',
      amount: 18.75,
      type: TransactionType.expense,
      category: 'Transport',
      date: _at(0),
      createdAt: _at(0),
      updatedAt: _at(0),
    ),
    Transaction(
      id: 'tx-6',
      title: 'Netflix Subscription',
      amount: 15.99,
      type: TransactionType.expense,
      category: 'Entertainment',
      date: _at(-3),
      createdAt: _at(-3),
      updatedAt: _at(-3),
    ),
    Transaction(
      id: 'tx-7',
      title: 'New Headphones',
      amount: 149.99,
      type: TransactionType.expense,
      category: 'Shopping',
      date: _at(-4),
      createdAt: _at(-4),
      updatedAt: _at(-4),
    ),
    Transaction(
      id: 'tx-8',
      title: 'Gym Membership',
      amount: 45,
      type: TransactionType.expense,
      category: 'Health',
      date: _at(-6),
      createdAt: _at(-6),
      updatedAt: _at(-6),
    ),
    Transaction(
      id: 'tx-9',
      title: 'Restaurant Dinner',
      amount: 62.30,
      type: TransactionType.expense,
      category: 'Food',
      date: _at(-2),
      createdAt: _at(-2),
      updatedAt: _at(-2),
    ),
    Transaction(
      id: 'tx-10',
      title: 'Stock Dividend',
      amount: 250,
      type: TransactionType.income,
      category: 'Investment',
      date: _at(-8),
      createdAt: _at(-8),
      updatedAt: _at(-8),
    ),
    Transaction(
      id: 'tx-11',
      title: 'Coffee Shop',
      amount: 12.50,
      type: TransactionType.expense,
      category: 'Food',
      date: _at(-1),
      createdAt: _at(-1),
      updatedAt: _at(-1),
    ),
    Transaction(
      id: 'tx-12',
      title: 'Internet Bill',
      amount: 59.99,
      type: TransactionType.expense,
      category: 'Bills',
      date: _at(-7),
      createdAt: _at(-7),
      updatedAt: _at(-7),
    ),
  ];
}
