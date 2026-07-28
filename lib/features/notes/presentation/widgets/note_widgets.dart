import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/utils/date_utils.dart';
import 'package:note_alarm_app/features/notes/models/note_model.dart';

class NoteCard extends StatelessWidget {
  const NoteCard({
    super.key,
    required this.note,
    required this.onTap,
    required this.onPin,
    required this.onFavorite,
    required this.onDelete,
  });

  final Note note;
  final VoidCallback onTap;
  final VoidCallback onPin;
  final VoidCallback onFavorite;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(note.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.error.withValues(alpha: 0.85),
          borderRadius: BorderRadius.circular(AppColors.radius),
        ),
        child: const Icon(Icons.delete_outline_rounded, color: Colors.white),
      ),
      confirmDismiss: (_) async => true,
      onDismissed: (_) => onDelete(),
      child: Hero(
        tag: 'note-${note.id}',
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            onLongPress: () => _showContextMenu(context),
            borderRadius: BorderRadius.circular(AppColors.radius),
            child: Ink(
              decoration: BoxDecoration(
                color: Theme.of(context).cardTheme.color,
                borderRadius: BorderRadius.circular(AppColors.radius),
                border: Border(left: BorderSide(color: note.color, width: 4)),
                boxShadow: [
                  BoxShadow(
                    color: note.color.withValues(alpha: 0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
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
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                        if (note.isPinned)
                          Icon(Icons.push_pin_rounded,
                              size: 16, color: note.color),
                        if (note.isFavorite)
                          const Padding(
                            padding: EdgeInsets.only(left: 4),
                            child: Icon(Icons.favorite_rounded,
                                size: 16, color: AppColors.error),
                          ),
                        if (note.isLocked)
                          const Padding(
                            padding: EdgeInsets.only(left: 4),
                            child: Icon(Icons.lock_rounded, size: 16),
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      note.isLocked ? '••••••••' : note.preview,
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
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      children: [
                        NoteTagChip(label: note.category, color: note.color),
                        const Spacer(),
                        ..._attachmentIcons(),
                        Text(
                          DateUtilsHelper.formatRelativeDate(note.updatedAt),
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withValues(alpha: 0.45),
                                  ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _attachmentIcons() {
    final icons = <IconData>[];
    if (note.hasRichText) icons.add(Icons.text_fields_rounded);
    if (note.hasVoice) icons.add(Icons.mic_rounded);
    if (note.hasImage) icons.add(Icons.image_rounded);
    if (note.hasPdf) icons.add(Icons.picture_as_pdf_rounded);
    return icons
        .map((i) => Padding(
              padding: const EdgeInsets.only(right: 4),
              child: Icon(i, size: 14, color: note.color.withValues(alpha: 0.7)),
            ))
        .toList();
  }

  void _showContextMenu(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(
                note.isPinned
                    ? Icons.push_pin_outlined
                    : Icons.push_pin_rounded,
              ),
              title: Text(note.isPinned ? 'Unpin' : 'Pin'),
              onTap: () {
                Navigator.pop(ctx);
                onPin();
              },
            ),
            ListTile(
              leading: Icon(
                note.isFavorite
                    ? Icons.favorite_border_rounded
                    : Icons.favorite_rounded,
              ),
              title: Text(note.isFavorite ? 'Unfavorite' : 'Favorite'),
              onTap: () {
                Navigator.pop(ctx);
                onFavorite();
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline_rounded,
                  color: AppColors.error),
              title: const Text('Delete',
                  style: TextStyle(color: AppColors.error)),
              onTap: () {
                Navigator.pop(ctx);
                onDelete();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class NoteGridItem extends StatelessWidget {
  const NoteGridItem({
    super.key,
    required this.note,
    required this.onTap,
    required this.onDelete,
  });

  final Note note;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'note-${note.id}',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppColors.radius),
          child: Ink(
            decoration: BoxDecoration(
              color: note.color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppColors.radius),
              border: Border.all(color: note.color.withValues(alpha: 0.25)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (note.isPinned)
                        Icon(Icons.push_pin_rounded, size: 14, color: note.color),
                      if (note.isFavorite) ...[
                        const SizedBox(width: 4),
                        const Icon(Icons.favorite_rounded,
                            size: 14, color: AppColors.error),
                      ],
                      const Spacer(),
                      if (note.isLocked)
                        const Icon(Icons.lock_rounded, size: 14),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    note.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const Spacer(),
                  Text(
                    note.isLocked ? 'Locked' : note.category,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: note.color,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class NoteTagChip extends StatelessWidget {
  const NoteTagChip({
    super.key,
    required this.label,
    required this.color,
    this.onDeleted,
  });

  final String label;
  final Color color;
  final VoidCallback? onDeleted;

  @override
  Widget build(BuildContext context) {
    if (onDeleted != null) {
      return Chip(
        label: Text(label),
        deleteIcon: const Icon(Icons.close_rounded, size: 16),
        onDeleted: onDeleted,
        backgroundColor: color.withValues(alpha: 0.12),
        labelStyle: TextStyle(color: color, fontWeight: FontWeight.w600),
        side: BorderSide.none,
        visualDensity: VisualDensity.compact,
      );
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class NoteColorPicker extends StatelessWidget {
  const NoteColorPicker({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final Color selected;
  final ValueChanged<Color> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.md,
      runSpacing: AppSpacing.md,
      children: NoteColors.presets.map((color) {
        final isSelected = color.toARGB32() == selected.toARGB32();
        return GestureDetector(
          onTap: () => onSelected(color),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: isSelected
                  ? Border.all(color: Colors.white, width: 3)
                  : null,
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: color.withValues(alpha: 0.5),
                        blurRadius: 8,
                      ),
                    ]
                  : null,
            ),
            child: isSelected
                ? const Icon(Icons.check_rounded, color: Colors.white, size: 20)
                : null,
          ),
        );
      }).toList(),
    );
  }
}

class NoteAttachmentPlaceholders extends StatelessWidget {
  const NoteAttachmentPlaceholders({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      children: [
        _PlaceholderChip(
          icon: Icons.text_fields_rounded,
          label: 'Rich Text',
        ),
        _PlaceholderChip(icon: Icons.mic_rounded, label: 'Voice'),
        _PlaceholderChip(icon: Icons.image_rounded, label: 'Image'),
        _PlaceholderChip(icon: Icons.picture_as_pdf_rounded, label: 'PDF'),
      ],
    );
  }
}

class _PlaceholderChip extends StatelessWidget {
  const _PlaceholderChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
      onPressed: () {},
    );
  }
}
