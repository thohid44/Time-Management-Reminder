import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/utils/responsive_helper.dart';
import 'package:note_alarm_app/core/widgets/animated_fab.dart';
import 'package:note_alarm_app/core/widgets/empty_widget.dart';
import 'package:note_alarm_app/core/widgets/search_field.dart';
import 'package:note_alarm_app/features/notes/models/note_model.dart';
import 'package:note_alarm_app/features/notes/presentation/widgets/note_widgets.dart';
import 'package:note_alarm_app/features/notes/providers/notes_provider.dart';
import 'package:note_alarm_app/features/shell/presentation/widgets/shell_tab_scaffold.dart';
import 'package:note_alarm_app/routes/route_names.dart';
import 'package:provider/provider.dart';

class NotesListScreen extends StatefulWidget {
  const NotesListScreen({super.key});

  @override
  State<NotesListScreen> createState() => _NotesListScreenState();
}

class _NotesListScreenState extends State<NotesListScreen> {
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
      context.read<NotesProvider>().setSearchQuery(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<NotesProvider>(
      builder: (context, provider, _) {
        final notes = provider.notes;

        return Stack(
          children: [
            ShellTabScaffold(
              title: 'Notes',
              actions: [
                IconButton(
                  tooltip: provider.isGridView ? 'List view' : 'Grid view',
                  icon: Icon(
                    provider.isGridView
                        ? Icons.view_list_rounded
                        : Icons.grid_view_rounded,
                  ),
                  onPressed: provider.toggleViewMode,
                ),
              ],
              body: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      0,
                      AppSpacing.lg,
                      AppSpacing.md,
                    ),
                    child: SearchField(
                      controller: _searchController,
                      hint: 'Search notes, tags, categories...',
                      onChanged: _onSearchChanged,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                    ),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: NoteFilter.values.map((f) {
                          final isSelected = provider.filter == f;
                          return Padding(
                            padding: const EdgeInsets.only(right: AppSpacing.sm),
                            child: FilterChip(
                              label: Text(_filterLabel(f)),
                              selected: isSelected,
                              onSelected: (_) => provider.setFilter(f),
                              selectedColor:
                                  AppColors.primary.withValues(alpha: 0.15),
                              checkmarkColor: AppColors.primary,
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Expanded(
                    child: notes.isEmpty
                        ? EmptyWidget(
                            icon: Icons.note_rounded,
                            title: 'No notes found',
                            subtitle: provider.searchQuery.isNotEmpty
                                ? 'Try a different search term'
                                : 'Create your first note',
                            actionLabel: 'New Note',
                            onAction: () =>
                                context.push(RouteNames.notesCreate),
                          )
                        : provider.isGridView
                            ? _buildGrid(context, notes, provider)
                            : _buildList(context, notes, provider),
                  ),
                ],
              ),
            ),
            Positioned(
              right: AppSpacing.lg,
              bottom: AppSpacing.lg,
              child: AnimatedFab(
                tooltip: 'New Note',
                onPressed: () => context.push(RouteNames.notesCreate),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildList(
    BuildContext context,
    List<Note> notes,
    NotesProvider provider,
  ) {
    return ListView.separated(
      padding: const EdgeInsets.all(AppSpacing.lg),
      itemCount: notes.length,
      separatorBuilder: (context, index) =>
          const SizedBox(height: AppSpacing.md),
      itemBuilder: (context, index) {
        final note = notes[index];
        return NoteCard(
          note: note,
          onTap: () => context.push('${RouteNames.notes}/${note.id}'),
          onPin: () => provider.togglePin(note.id),
          onFavorite: () => provider.toggleFavorite(note.id),
          onDelete: () => provider.deleteNote(note.id),
        )
            .animate()
            .fadeIn(delay: Duration(milliseconds: 40 * index))
            .slideX(begin: 0.03);
      },
    );
  }

  Widget _buildGrid(
    BuildContext context,
    List<Note> notes,
    NotesProvider provider,
  ) {
    final crossAxisCount =
        ResponsiveHelper.gridCrossAxisCount(context, phone: 2);

    return GridView.builder(
      padding: const EdgeInsets.all(AppSpacing.lg),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: AppSpacing.md,
        mainAxisSpacing: AppSpacing.md,
        childAspectRatio: 1.1,
      ),
      itemCount: notes.length,
      itemBuilder: (context, index) {
        final note = notes[index];
        return NoteGridItem(
          note: note,
          onTap: () => context.push('${RouteNames.notes}/${note.id}'),
          onDelete: () => provider.deleteNote(note.id),
        )
            .animate()
            .fadeIn(delay: Duration(milliseconds: 40 * index))
            .scale(begin: const Offset(0.95, 0.95));
      },
    );
  }

  String _filterLabel(NoteFilter filter) {
    return switch (filter) {
      NoteFilter.all => 'All',
      NoteFilter.pinned => 'Pinned',
      NoteFilter.recent => 'Recent',
      NoteFilter.favorite => 'Favorite',
    };
  }
}
