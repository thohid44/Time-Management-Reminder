import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/utils/date_utils.dart';
import 'package:note_alarm_app/features/alarm/models/alarm_model.dart';

class AlarmTile extends StatelessWidget {
  const AlarmTile({
    super.key,
    required this.alarm,
    required this.linkedNoteTitle,
    required this.onTap,
    required this.onToggle,
    required this.onDelete,
  });

  final Alarm alarm;
  final String? linkedNoteTitle;
  final VoidCallback onTap;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(alarm.id),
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
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 250),
        opacity: alarm.isEnabled ? 1 : 0.45,
        child: Material(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(AppColors.radius),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(AppColors.radius),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          DateUtilsHelper.formatTime(alarm.time),
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                fontWeight: FontWeight.w800,
                                color: alarm.isEnabled
                                    ? AppColors.primary
                                    : Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withValues(alpha: 0.4),
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          alarm.label,
                          style:
                              Theme.of(context).textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        RepeatDayChips(repeatDays: alarm.repeatDays),
                        if (linkedNoteTitle != null) ...[
                          const SizedBox(height: AppSpacing.sm),
                          Row(
                            children: [
                              Icon(
                                Icons.note_rounded,
                                size: 14,
                                color: AppColors.secondary
                                    .withValues(alpha: 0.8),
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  linkedNoteTitle!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall
                                      ?.copyWith(
                                        color: AppColors.secondary,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ],
                        if (alarm.mathChallengeEnabled) ...[
                          const SizedBox(height: 4),
                          Text(
                            'Math challenge · Snooze ${alarm.snoozeMinutes}m',
                            style:
                                Theme.of(context).textTheme.labelSmall?.copyWith(
                                      color: AppColors.accent,
                                    ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Switch.adaptive(
                    value: alarm.isEnabled,
                    onChanged: (_) => onToggle(),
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

class RepeatDayChips extends StatelessWidget {
  const RepeatDayChips({super.key, required this.repeatDays});

  final List<int> repeatDays;

  @override
  Widget build(BuildContext context) {
    if (repeatDays.isEmpty) {
      return Text(
        'Once',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: Theme.of(context)
                  .colorScheme
                  .onSurface
                  .withValues(alpha: 0.5),
            ),
      );
    }

    return Wrap(
      spacing: 4,
      children: AlarmWeekday.all.map((day) {
        final selected = repeatDays.contains(day);
        return Container(
          width: 26,
          height: 26,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected
                ? AppColors.primary.withValues(alpha: 0.15)
                : Colors.transparent,
            border: Border.all(
              color: selected
                  ? AppColors.primary
                  : Theme.of(context)
                      .colorScheme
                      .outline
                      .withValues(alpha: 0.3),
            ),
            shape: BoxShape.circle,
          ),
          child: Text(
            AlarmWeekday.shortLabel(day),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: selected ? AppColors.primary : null,
                  fontSize: 10,
                ),
          ),
        );
      }).toList(),
    );
  }
}

class RepeatDaySelector extends StatelessWidget {
  const RepeatDaySelector({
    super.key,
    required this.selectedDays,
    required this.onChanged,
  });

  final List<int> selectedDays;
  final ValueChanged<List<int>> onChanged;

  void _toggle(int day) {
    final updated = List<int>.from(selectedDays);
    if (updated.contains(day)) {
      updated.remove(day);
    } else {
      updated.add(day);
    }
    updated.sort();
    onChanged(updated);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: AlarmWeekday.all.map((day) {
        final isSelected = selectedDays.contains(day);
        return GestureDetector(
          onTap: () => _toggle(day),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primary
                  : AppColors.primary.withValues(alpha: 0.08),
              shape: BoxShape.circle,
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.35),
                        blurRadius: 8,
                      ),
                    ]
                  : null,
            ),
            child: Text(
              AlarmWeekday.shortLabel(day),
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: isSelected ? Colors.white : AppColors.primary,
                  ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class SnoozeSelector extends StatelessWidget {
  const SnoozeSelector({
    super.key,
    required this.selectedMinutes,
    required this.onSelected,
  });

  final int selectedMinutes;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      children: AlarmWeekday.snoozeOptions.map((minutes) {
        return ChoiceChip(
          label: Text('$minutes min'),
          selected: selectedMinutes == minutes,
          onSelected: (_) => onSelected(minutes),
          selectedColor: AppColors.accent.withValues(alpha: 0.2),
        );
      }).toList(),
    );
  }
}

class ToneSelector extends StatelessWidget {
  const ToneSelector({
    super.key,
    required this.selectedTone,
    required this.onSelected,
  });

  final String selectedTone;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: AlarmWeekday.toneOptions.map((tone) {
        return ChoiceChip(
          avatar: const Icon(Icons.music_note_rounded, size: 18),
          label: Text(tone),
          selected: selectedTone == tone,
          onSelected: (_) => onSelected(tone),
        );
      }).toList(),
    );
  }
}
