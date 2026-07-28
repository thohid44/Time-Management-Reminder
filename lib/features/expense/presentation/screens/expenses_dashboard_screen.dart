import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/animated_fab.dart';
import 'package:note_alarm_app/core/widgets/modern_app_bar.dart';
import 'package:note_alarm_app/core/widgets/section_title.dart';
import 'package:note_alarm_app/features/expense/presentation/widgets/expense_widgets.dart';
import 'package:note_alarm_app/features/expense/providers/expenses_provider.dart';
import 'package:note_alarm_app/routes/route_names.dart';
import 'package:provider/provider.dart';

class ExpensesDashboardScreen extends StatelessWidget {
  const ExpensesDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ExpensesProvider>(
      builder: (context, provider, _) {
        final categories = provider.expenseCategoryBreakdown;
        final transactions = provider.recentTransactions;

        return Scaffold(
          appBar: ModernAppBar(
            title: 'Expense Tracker',
            showGradient: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () =>
                  context.canPop() ? context.pop() : context.go(RouteNames.home),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              BalanceCard(
                income: provider.totalIncome,
                expense: provider.totalExpense,
                balance: provider.balance,
                currency: provider.currency,
              )
                  .animate()
                  .fadeIn(duration: 300.ms)
                  .slideY(begin: 0.05, end: 0),
              const SizedBox(height: AppSpacing.xl),
              CategoryBreakdownChart(
                categories: categories,
                currency: provider.currency,
              ),
              const SizedBox(height: AppSpacing.xl),
              SectionTitle(
                title: 'Categories',
                action: provider.categoryFilter != null
                    ? TextButton(
                        onPressed: () => provider.setCategoryFilter(null),
                        child: const Text('Clear'),
                      )
                    : null,
              ),
              const SizedBox(height: AppSpacing.sm),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: categories.map((cat) {
                    final isSelected = provider.categoryFilter == cat.category;
                    return Padding(
                      padding: const EdgeInsets.only(right: AppSpacing.sm),
                      child: CategoryChip(
                        label: cat.category,
                        amount: cat.amount,
                        color: cat.color,
                        isSelected: isSelected,
                        currency: provider.currency,
                        onTap: () => provider.setCategoryFilter(
                          isSelected ? null : cat.category,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              SectionTitle(
                title: provider.categoryFilter != null
                    ? 'Filtered Transactions'
                    : 'Recent Transactions',
              ),
              const SizedBox(height: AppSpacing.sm),
              ...transactions.asMap().entries.map((entry) {
                final tx = entry.value;
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: TransactionTile(
                    transaction: tx,
                    currency: provider.currency,
                    onTap: () => context.push(
                      '${RouteNames.expense}/${tx.id}/edit',
                    ),
                    onDelete: () => provider.deleteTransaction(tx.id),
                  )
                      .animate()
                      .fadeIn(delay: Duration(milliseconds: 40 * entry.key))
                      .slideX(begin: 0.03),
                );
              }),
              const SizedBox(height: AppSpacing.xxl),
            ],
          ),
          floatingActionButton: AnimatedFab(
            onPressed: () => context.push('${RouteNames.expense}/create'),
            tooltip: 'Add Transaction',
          ),
        );
      },
    );
  }
}
