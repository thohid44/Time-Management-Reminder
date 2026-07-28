import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/animated_fab.dart';
import 'package:note_alarm_app/core/widgets/empty_widget.dart';
import 'package:note_alarm_app/core/widgets/modern_app_bar.dart';
import 'package:note_alarm_app/core/widgets/search_field.dart';
import 'package:note_alarm_app/core/widgets/section_title.dart';
import 'package:note_alarm_app/features/journal/presentation/widgets/journal_widgets.dart';
import 'package:note_alarm_app/features/journal/providers/journals_provider.dart';
import 'package:note_alarm_app/routes/route_names.dart';
import 'package:provider/provider.dart';

class JournalsListScreen extends StatefulWidget {
  const JournalsListScreen({super.key});

  @override
  State<JournalsListScreen> createState() => _JournalsListScreenState();
}

class _JournalsListScreenState extends State<JournalsListScreen> {
  final _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      context.read<JournalsProvider>().setSearchQuery(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<JournalsProvider>(
      builder: (context, provider, _) {
        final groups = provider.groupedEntries;

        return Scaffold(
          appBar: ModernAppBar(
            title: 'Journal',
            showGradient: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () =>
                  context.canPop() ? context.pop() : context.go(RouteNames.home),
            ),
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.sm,
                ),
                child: SearchField(
                  controller: _searchController,
                  hint: 'Search journal entries...',
                  onChanged: _onSearchChanged,
                ),
              ),
              Expanded(
                child: groups.isEmpty
                    ? EmptyWidget(
                        icon: Icons.menu_book_rounded,
                        title: 'No journal entries',
                        subtitle: 'Start writing to capture your thoughts',
                        actionLabel: 'New Entry',
                        onAction: () => context.push(RouteNames.journalCreate),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.lg,
                          AppSpacing.sm,
                          AppSpacing.lg,
                          AppSpacing.xxl,
                        ),
                        itemCount: groups.length,
                        itemBuilder: (context, groupIndex) {
                          final group = groups[groupIndex];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              SectionTitle(title: group.headerLabel),
                              ...group.entries.asMap().entries.map((entry) {
                                final index = entry.key;
                                final journal = entry.value;
                                return Padding(
                                  padding: const EdgeInsets.only(
                                    bottom: AppSpacing.md,
                                  ),
                                  child: JournalCard(
                                    entry: journal,
                                    onTap: () => context.push(
                                      '${RouteNames.journal}/${journal.id}',
                                    ),
                                    onDelete: () =>
                                        provider.deleteEntry(journal.id),
                                  )
                                      .animate()
                                      .fadeIn(
                                        delay: Duration(
                                          milliseconds: 40 * index,
                                        ),
                                      )
                                      .slideX(begin: 0.03),
                                );
                              }),
                              if (groupIndex < groups.length - 1)
                                const SizedBox(height: AppSpacing.lg),
                            ],
                          );
                        },
                      ),
              ),
            ],
          ),
          floatingActionButton: AnimatedFab(
            onPressed: () => context.push(RouteNames.journalCreate),
            tooltip: 'New Entry',
          ),
        );
      },
    );
  }
}
