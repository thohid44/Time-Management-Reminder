import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/confirmation_dialog.dart';
import 'package:note_alarm_app/core/widgets/modern_app_bar.dart';
import 'package:note_alarm_app/features/notes/presentation/widgets/note_widgets.dart';
import 'package:note_alarm_app/features/notes/providers/notes_provider.dart';
import 'package:note_alarm_app/routes/route_names.dart';
import 'package:provider/provider.dart';

class NoteDetailScreen extends StatelessWidget {
  const NoteDetailScreen({super.key, required this.noteId});

  final String noteId;

  @override
  Widget build(BuildContext context) {
    final note = context.watch<NotesProvider>().getById(noteId);

    if (note == null) {
      return Scaffold(
        appBar: ModernAppBar(title: 'Note not found'),
        body: const Center(child: Text('This note no longer exists.')),
      );
    }

    return Scaffold(
      appBar: ModernAppBar(
        title: 'Note',
        showGradient: true,
        actions: [
          IconButton(
            icon: Icon(
              note.isFavorite
                  ? Icons.favorite_rounded
                  : Icons.favorite_border_rounded,
              color: note.isFavorite ? AppColors.error : null,
            ),
            onPressed: () =>
                context.read<NotesProvider>().toggleFavorite(note.id),
          ),
          IconButton(
            icon: const Icon(Icons.edit_rounded),
            onPressed: () =>
                context.push('${RouteNames.notes}/${note.id}/edit'),
          ),
          PopupMenuButton<String>(
            onSelected: (value) async {
              final provider = context.read<NotesProvider>();
              switch (value) {
                case 'pin':
                  provider.togglePin(note.id);
                case 'lock':
                  provider.toggleLock(note.id);
                case 'delete':
                  final confirmed = await ConfirmationDialog.show(
                    context: context,
                    title: 'Delete note?',
                    message:
                        'This note will be permanently deleted.',
                  );
                  if (confirmed && context.mounted) {
                    provider.deleteNote(note.id);
                    context.pop();
                  }
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'pin',
                child: Text(note.isPinned ? 'Unpin' : 'Pin'),
              ),
              PopupMenuItem(
                value: 'lock',
                child: Text(note.isLocked ? 'Unlock' : 'Lock'),
              ),
              const PopupMenuItem(
                value: 'delete',
                child: Text('Delete', style: TextStyle(color: AppColors.error)),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'note-${note.id}',
              child: Material(
                color: Colors.transparent,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: note.color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(AppColors.radius),
                    border: Border(
                      left: BorderSide(color: note.color, width: 4),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          if (note.isPinned)
                            Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: Icon(Icons.push_pin_rounded,
                                  size: 18, color: note.color),
                            ),
                          if (note.isLocked)
                            const Padding(
                              padding: EdgeInsets.only(right: 6),
                              child: Icon(Icons.lock_rounded, size: 18),
                            ),
                          Expanded(
                            child: Text(
                              note.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(fontWeight: FontWeight.w800),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      NoteTagChip(label: note.category, color: note.color),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            Text(
              note.isLocked ? '••••••••••••••••' : note.content,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    height: 1.6,
                  ),
            ),
            if (note.tags.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.xl),
              Text(
                'Tags',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: note.tags
                    .map((t) => NoteTagChip(label: t, color: note.color))
                    .toList(),
              ),
            ],
            if (note.hasRichText ||
                note.hasVoice ||
                note.hasImage ||
                note.hasPdf) ...[
              const SizedBox(height: AppSpacing.xl),
              const NoteAttachmentPlaceholders(),
            ],
            const SizedBox(height: AppSpacing.xl),
            _MetadataRow(
              icon: Icons.schedule_rounded,
              label: 'Updated',
              value: DateFormat.yMMMd().add_jm().format(note.updatedAt),
            ),
            _MetadataRow(
              icon: Icons.event_rounded,
              label: 'Created',
              value: DateFormat.yMMMd().format(note.createdAt),
            ),
            if (note.linkedAlarmId != null)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.md),
                child: Chip(
                  avatar: const Icon(Icons.alarm_rounded, size: 18),
                  label: const Text('Linked alarm'),
                  backgroundColor: AppColors.accent.withValues(alpha: 0.12),
                ),
              ),
            const SizedBox(height: AppSpacing.xl),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => context.push(
                  '${RouteNames.alarmCreate}?noteId=${note.id}',
                ),
                icon: const Icon(Icons.alarm_add_rounded),
                label: const Text('Link to Alarm'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetadataRow extends StatelessWidget {
  const _MetadataRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.primary),
          const SizedBox(width: AppSpacing.sm),
          Text(
            '$label: ',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          Text(value, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
