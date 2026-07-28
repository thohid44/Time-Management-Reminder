import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/app_snack_bar.dart';
import 'package:note_alarm_app/features/journal/models/journal_model.dart';

class MoodSelector extends StatelessWidget {
  const MoodSelector({
    super.key,
    required this.selected,
    required this.onSelected,
    this.readOnly = false,
  });

  final JournalMood selected;
  final ValueChanged<JournalMood> onSelected;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: JournalMood.values.map((mood) {
          final isSelected = mood == selected;
          final color = JournalMoodConstants.color(mood);

          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: ChoiceChip(
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    JournalMoodConstants.emoji(mood),
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(width: 6),
                  Text(JournalMoodConstants.label(mood)),
                ],
              ),
              selected: isSelected,
              onSelected: readOnly ? null : (_) => onSelected(mood),
              selectedColor: color.withValues(alpha: 0.2),
              side: BorderSide(
                color: isSelected
                    ? color
                    : Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class JournalCard extends StatelessWidget {
  const JournalCard({
    super.key,
    required this.entry,
    required this.onTap,
    this.onDelete,
  });

  final JournalEntry entry;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final moodColor = JournalMoodConstants.color(entry.mood);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppColors.radius),
        child: Ink(
          decoration: BoxDecoration(
            color: Theme.of(context).cardTheme.color,
            borderRadius: BorderRadius.circular(AppColors.radius),
            border: Border.all(
              color: Theme.of(context)
                  .colorScheme
                  .outline
                  .withValues(alpha: 0.12),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: moodColor.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        JournalMoodConstants.emoji(entry.mood),
                        style: const TextStyle(fontSize: 22),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            JournalMoodConstants.label(entry.mood),
                            style:
                                Theme.of(context).textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: moodColor,
                                    ),
                          ),
                          Text(
                            entry.formattedTime,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withValues(alpha: 0.5),
                                ),
                          ),
                        ],
                      ),
                    ),
                    if (onDelete != null)
                      IconButton(
                        icon: Icon(
                          Icons.delete_outline_rounded,
                          size: 20,
                          color: Theme.of(context)
                              .colorScheme
                              .onSurface
                              .withValues(alpha: 0.4),
                        ),
                        onPressed: onDelete,
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  entry.preview,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        height: 1.5,
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withValues(alpha: 0.85),
                      ),
                ),
                if (entry.hasImage || entry.hasVoice) ...[
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      if (entry.hasImage)
                        _AttachmentChip(
                          icon: Icons.image_outlined,
                          label: 'Photo',
                        ),
                      if (entry.hasImage && entry.hasVoice)
                        const SizedBox(width: AppSpacing.sm),
                      if (entry.hasVoice)
                        _AttachmentChip(
                          icon: Icons.mic_outlined,
                          label: 'Voice',
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AttachmentChip extends StatelessWidget {
  const _AttachmentChip({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.primary),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.primary,
                ),
          ),
        ],
      ),
    );
  }
}

class JournalEditor extends StatelessWidget {
  const JournalEditor({
    super.key,
    required this.controller,
    required this.mood,
    required this.onMoodChanged,
    required this.hasImage,
    required this.hasVoice,
    required this.onImageToggle,
    required this.onVoiceToggle,
    this.readOnly = false,
  });

  final TextEditingController controller;
  final JournalMood mood;
  final ValueChanged<JournalMood> onMoodChanged;
  final bool hasImage;
  final bool hasVoice;
  final ValueChanged<bool> onImageToggle;
  final ValueChanged<bool> onVoiceToggle;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'How are you feeling?',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: AppSpacing.md),
        MoodSelector(
          selected: mood,
          onSelected: onMoodChanged,
          readOnly: readOnly,
        ),
        const SizedBox(height: AppSpacing.xl),
        Text(
          'Your thoughts',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: AppSpacing.md),
        TextFormField(
          controller: controller,
          readOnly: readOnly,
          maxLines: 12,
          decoration: InputDecoration(
            hintText: 'Write about your day, thoughts, or gratitude...',
            alignLabelWithHint: true,
            filled: true,
            fillColor: Theme.of(context).cardTheme.color,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppColors.radius),
              borderSide: BorderSide(
                color: Theme.of(context)
                    .colorScheme
                    .outline
                    .withValues(alpha: 0.15),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppColors.radius),
              borderSide: BorderSide(
                color: Theme.of(context)
                    .colorScheme
                    .outline
                    .withValues(alpha: 0.15),
              ),
            ),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please write something';
            }
            return null;
          },
        ),
        const SizedBox(height: AppSpacing.xl),
        Text(
          'Attachments',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            Expanded(
              child: _AttachmentToggle(
                icon: Icons.image_outlined,
                label: 'Photo',
                selected: hasImage,
                onTap: readOnly
                    ? null
                    : () {
                        if (!hasImage) {
                          AppSnackBar.show(context, 'Photo picker — UI placeholder');
                        }
                        onImageToggle(!hasImage);
                      },
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: _AttachmentToggle(
                icon: Icons.mic_outlined,
                label: 'Voice note',
                selected: hasVoice,
                onTap: readOnly
                    ? null
                    : () {
                        if (!hasVoice) {
                          AppSnackBar.show(context, 'Voice recorder — UI placeholder');
                        }
                        onVoiceToggle(!hasVoice);
                      },
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AttachmentToggle extends StatelessWidget {
  const _AttachmentToggle({
    required this.icon,
    required this.label,
    required this.selected,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppColors.radius),
        child: Ink(
          decoration: BoxDecoration(
            color: selected
                ? AppColors.primary.withValues(alpha: 0.12)
                : Theme.of(context).cardTheme.color,
            borderRadius: BorderRadius.circular(AppColors.radius),
            border: Border.all(
              color: selected
                  ? AppColors.primary
                  : Theme.of(context)
                      .colorScheme
                      .outline
                      .withValues(alpha: 0.15),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: AppSpacing.lg,
              horizontal: AppSpacing.md,
            ),
            child: Column(
              children: [
                Icon(
                  icon,
                  color: selected
                      ? AppColors.primary
                      : Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: 0.5),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: selected
                            ? AppColors.primary
                            : Theme.of(context)
                                .colorScheme
                                .onSurface
                                .withValues(alpha: 0.6),
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w500,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
