import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/utils/date_utils.dart';
import 'package:note_alarm_app/core/widgets/section_title.dart';
import 'package:note_alarm_app/features/home/models/dashboard_models.dart';

class RecentNotesList extends StatelessWidget {
  const RecentNotesList({
    super.key,
    required this.notes,
    required this.onNoteTap,
    required this.onViewAll,
  });

  final List<DashboardNotePreview> notes;
  final void Function(DashboardNotePreview note) onNoteTap;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(
          title: 'Recent Notes',
          actionLabel: 'See all',
          onAction: onViewAll,
        ),
        const SizedBox(height: AppSpacing.sm),
        SizedBox(
          height: 140,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: notes.length,
            separatorBuilder: (context, index) =>
                const SizedBox(width: AppSpacing.md),
            itemBuilder: (context, index) {
              final note = notes[index];
              return _NotePreviewCard(
                note: note,
                onTap: () => onNoteTap(note),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _NotePreviewCard extends StatelessWidget {
  const _NotePreviewCard({
    required this.note,
    required this.onTap,
  });

  final DashboardNotePreview note;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 200,
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(20),
          border: Border(
            left: BorderSide(color: note.color, width: 4),
          ),
          boxShadow: [
            BoxShadow(
              color: note.color.withValues(alpha: 0.1),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    note.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
                if (note.isPinned)
                  Icon(
                    Icons.push_pin_rounded,
                    size: 14,
                    color: note.color,
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Expanded(
              child: Text(
                note.preview,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: 0.6),
                      height: 1.4,
                    ),
              ),
            ),
            Text(
              DateUtilsHelper.formatRelativeDate(note.updatedAt),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.45),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
