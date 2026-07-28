import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/app_snack_bar.dart';
import 'package:note_alarm_app/core/widgets/confirmation_dialog.dart';
import 'package:note_alarm_app/core/widgets/custom_text_field.dart';
import 'package:note_alarm_app/core/widgets/modern_app_bar.dart';
import 'package:note_alarm_app/core/widgets/section_title.dart';
import 'package:note_alarm_app/features/expense/models/transaction_model.dart';
import 'package:note_alarm_app/features/expense/presentation/widgets/expense_widgets.dart';
import 'package:note_alarm_app/features/expense/providers/expenses_provider.dart';
import 'package:note_alarm_app/features/reminder/presentation/widgets/reminder_widgets.dart';
import 'package:provider/provider.dart';

class TransactionEditorScreen extends StatefulWidget {
  const TransactionEditorScreen({super.key, this.transactionId});

  final String? transactionId;

  bool get isEditing => transactionId != null;

  @override
  State<TransactionEditorScreen> createState() =>
      _TransactionEditorScreenState();
}

class _TransactionEditorScreenState extends State<TransactionEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _amountController;

  late TransactionType _type;
  late String _category;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    final tx = widget.transactionId != null
        ? context.read<ExpensesProvider>().getById(widget.transactionId!)
        : null;

    _titleController = TextEditingController(text: tx?.title ?? '');
    _amountController = TextEditingController(
      text: tx != null ? tx.amount.toStringAsFixed(2) : '',
    );
    _type = tx?.type ?? TransactionType.expense;
    _category = tx?.category ?? TransactionConstants.expenseCategories.first;
    _selectedDate = tx?.date ?? DateTime.now();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  List<String> get _categories => _type == TransactionType.income
      ? TransactionConstants.incomeCategories
      : TransactionConstants.expenseCategories;

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final amount = double.tryParse(_amountController.text.trim());
    if (amount == null || amount <= 0) {
      AppSnackBar.show(context, 'Please enter a valid amount');
      return;
    }

    final provider = context.read<ExpensesProvider>();

    if (widget.isEditing) {
      final existing = provider.getById(widget.transactionId!);
      if (existing == null) return;
      provider.updateTransaction(
        existing.copyWith(
          title: _titleController.text.trim(),
          amount: amount,
          type: _type,
          category: _category,
          date: _selectedDate,
        ),
      );
    } else {
      provider.createTransaction(
        title: _titleController.text.trim(),
        amount: amount,
        type: _type,
        category: _category,
        date: _selectedDate,
      );
    }

    if (mounted) {
      AppSnackBar.show(
        context,
        widget.isEditing ? 'Transaction updated' : 'Transaction added',
      );
      context.pop();
    }
  }

  Future<void> _delete() async {
    final confirmed = await ConfirmationDialog.show(
      context: context,
      title: 'Delete transaction?',
      message: 'This transaction will be permanently deleted.',
    );
    if (!confirmed || !mounted) return;

    context.read<ExpensesProvider>().deleteTransaction(widget.transactionId!);
    if (mounted) {
      AppSnackBar.show(context, 'Transaction deleted');
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isEditing &&
        context.watch<ExpensesProvider>().getById(widget.transactionId!) ==
            null) {
      return Scaffold(
        appBar: ModernAppBar(title: 'Transaction not found'),
        body: const Center(child: Text('This transaction no longer exists.')),
      );
    }

    return Scaffold(
      appBar: ModernAppBar(
        title: widget.isEditing ? 'Edit Transaction' : 'Add Transaction',
        showGradient: true,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => context.pop(),
        ),
        actions: [
          if (widget.isEditing)
            IconButton(
              icon: const Icon(Icons.delete_outline_rounded),
              onPressed: _delete,
            ),
          TextButton(onPressed: _save, child: const Text('Save')),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            TransactionTypeSelector(
              selected: _type,
              onSelected: (type) {
                setState(() {
                  _type = type;
                  if (!_categories.contains(_category)) {
                    _category = _categories.first;
                  }
                });
              },
            ),
            const SizedBox(height: AppSpacing.xl),
            CustomTextField(
              controller: _titleController,
              label: 'Title',
              hint: 'e.g. Grocery shopping',
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a title';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.lg),
            CustomTextField(
              controller: _amountController,
              label: 'Amount',
              hint: '0.00',
              prefixIcon: const Icon(Icons.attach_money_rounded),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter an amount';
                }
                final amount = double.tryParse(value.trim());
                if (amount == null || amount <= 0) {
                  return 'Enter a valid amount';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionTitle(title: 'Category'),
            TransactionCategorySelector(
              type: _type,
              selected: _category,
              onSelected: (c) => setState(() => _category = c),
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionTitle(title: 'Date'),
            ReminderDatePicker(
              selectedDate: _selectedDate,
              onDateSelected: (date) => setState(() => _selectedDate = date),
            ),
            const SizedBox(height: AppSpacing.xxl),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.check_rounded),
              label: Text(
                widget.isEditing ? 'Update Transaction' : 'Add Transaction',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
