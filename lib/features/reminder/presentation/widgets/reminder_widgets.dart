import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/utils/date_utils.dart';
import 'package:note_alarm_app/features/reminder/models/reminder_model.dart';
import 'package:table_calendar/table_calendar.dart';

class ReminderCard extends StatelessWidget {
  const ReminderCard({
    super.key,
    required this.reminder,
    required this.onTap,
    required this.onToggleComplete,
    required this.onDelete,
  });

  final Reminder reminder;
  final VoidCallback onTap;
  final VoidCallback onToggleComplete;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final priorityColor = ReminderConstants.priorityColor(reminder.priority);

    return Dismissible(
      key: ValueKey(reminder.id),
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
      child: Material(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(AppColors.radius),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppColors.radius),
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppColors.radius),
              border: Border(
                left: BorderSide(color: reminder.color, width: 4),
              ),
              boxShadow: [
                BoxShadow(
                  color: reminder.color.withValues(alpha: 0.06),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: onToggleComplete,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 24,
                    height: 24,
                    margin: const EdgeInsets.only(top: 2),
                    decoration: BoxDecoration(
                      color: reminder.isCompleted
                          ? AppColors.success
                          : Colors.transparent,
                      border: Border.all(
                        color: reminder.isCompleted
                            ? AppColors.success
                            : priorityColor,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: reminder.isCompleted
                        ? const Icon(Icons.check_rounded,
                            size: 16, color: Colors.white)
                        : null,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              reminder.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    decoration: reminder.isCompleted
                                        ? TextDecoration.lineThrough
                                        : null,
                                  ),
                            ),
                          ),
                          PriorityBadge(priority: reminder.priority),
                        ],
                      ),
                      if (reminder.description.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          reminder.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withValues(alpha: 0.6),
                                  ),
                        ),
                      ],
                      const SizedBox(height: AppSpacing.sm),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          _InfoChip(
                            icon: Icons.schedule_rounded,
                            label: _formatDateTime(reminder),
                          ),
                          _InfoChip(
                            icon: Icons.repeat_rounded,
                            label: ReminderConstants.repeatLabel(
                              reminder.repeat,
                            ),
                          ),
                          _InfoChip(
                            icon: Icons.label_outline_rounded,
                            label: reminder.category,
                          ),
                          if (reminder.location != null)
                            _InfoChip(
                              icon: Icons.location_on_outlined,
                              label: 'Location',
                            ),
                          if (!reminder.notificationEnabled)
                            const _InfoChip(
                              icon: Icons.notifications_off_outlined,
                              label: 'Muted',
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatDateTime(Reminder r) {
    if (r.isToday) {
      return 'Today ${DateUtilsHelper.formatTime(r.time)}';
    }
    return '${DateFormat.MMMd().format(r.dateTime)} '
        '${DateUtilsHelper.formatTime(r.time)}';
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: AppColors.primary.withValues(alpha: 0.7)),
        const SizedBox(width: 3),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Theme.of(context)
                    .colorScheme
                    .onSurface
                    .withValues(alpha: 0.55),
              ),
        ),
      ],
    );
  }
}

class PriorityBadge extends StatelessWidget {
  const PriorityBadge({super.key, required this.priority});

  final ReminderPriority priority;

  @override
  Widget build(BuildContext context) {
    final color = ReminderConstants.priorityColor(priority);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        ReminderConstants.priorityLabel(priority),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class RepeatSelector extends StatelessWidget {
  const RepeatSelector({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final ReminderRepeat selected;
  final ValueChanged<ReminderRepeat> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: ReminderRepeat.values.map((repeat) {
        final isSelected = repeat == selected;
        return ChoiceChip(
          label: Text(ReminderConstants.repeatLabel(repeat)),
          selected: isSelected,
          onSelected: (_) => onSelected(repeat),
          selectedColor: AppColors.primary.withValues(alpha: 0.15),
        );
      }).toList(),
    );
  }
}

class ReminderDatePicker extends StatelessWidget {
  const ReminderDatePicker({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
  });

  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(AppColors.radius),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.15),
        ),
      ),
      child: TableCalendar<void>(
        firstDay: DateTime.now().subtract(const Duration(days: 365)),
        lastDay: DateTime.now().add(const Duration(days: 365 * 2)),
        focusedDay: selectedDate,
        selectedDayPredicate: (day) => isSameDay(day, selectedDate),
        onDaySelected: (selected, focused) => onDateSelected(selected),
        calendarStyle: CalendarStyle(
          todayDecoration: BoxDecoration(
            color: AppColors.secondary.withValues(alpha: 0.25),
            shape: BoxShape.circle,
          ),
          selectedDecoration: const BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
          weekendTextStyle: TextStyle(
            color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
        headerStyle: HeaderStyle(
          titleCentered: true,
          formatButtonVisible: false,
          titleTextStyle: Theme.of(context).textTheme.titleSmall!.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
      ),
    );
  }
}

class ReminderTimePicker extends StatefulWidget {
  const ReminderTimePicker({
    super.key,
    required this.selectedTime,
    required this.onTimeChanged,
  });

  final TimeOfDay selectedTime;
  final ValueChanged<TimeOfDay> onTimeChanged;

  @override
  State<ReminderTimePicker> createState() => _ReminderTimePickerState();
}

class _ReminderTimePickerState extends State<ReminderTimePicker> {
  late FixedExtentScrollController _hourController;
  late FixedExtentScrollController _minuteController;
  late bool _isPm;

  @override
  void initState() {
    super.initState();
    _isPm = widget.selectedTime.period == DayPeriod.pm;
    _hourController = FixedExtentScrollController(
      initialItem: widget.selectedTime.hourOfPeriod == 0
          ? 11
          : widget.selectedTime.hourOfPeriod - 1,
    );
    _minuteController = FixedExtentScrollController(
      initialItem: widget.selectedTime.minute,
    );
  }

  @override
  void dispose() {
    _hourController.dispose();
    _minuteController.dispose();
    super.dispose();
  }

  void _emit() {
    final hourIndex = _hourController.selectedItem;
    final hour12 = hourIndex + 1;
    final minute = _minuteController.selectedItem;
    var hour24 = hour12 % 12;
    if (_isPm) hour24 += 12;
    widget.onTimeChanged(TimeOfDay(hour: hour24, minute: minute));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(AppColors.radius),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.15),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _Wheel(
            controller: _hourController,
            itemCount: 12,
            builder: (i) => Text(
              '${i + 1}',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            onChanged: _emit,
          ),
          Text(
            ':',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary,
                ),
          ),
          _Wheel(
            controller: _minuteController,
            itemCount: 60,
            builder: (i) => Text(
              i.toString().padLeft(2, '0'),
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            onChanged: _emit,
          ),
          const SizedBox(width: AppSpacing.md),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _PeriodButton(
                label: 'AM',
                selected: !_isPm,
                onTap: () {
                  setState(() => _isPm = false);
                  _emit();
                },
              ),
              const SizedBox(height: AppSpacing.sm),
              _PeriodButton(
                label: 'PM',
                selected: _isPm,
                onTap: () {
                  setState(() => _isPm = true);
                  _emit();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Wheel extends StatelessWidget {
  const _Wheel({
    required this.controller,
    required this.itemCount,
    required this.builder,
    required this.onChanged,
  });

  final FixedExtentScrollController controller;
  final int itemCount;
  final Widget Function(int index) builder;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 64,
      child: ListWheelScrollView.useDelegate(
        controller: controller,
        itemExtent: 44,
        physics: const FixedExtentScrollPhysics(),
        perspective: 0.003,
        onSelectedItemChanged: (_) => onChanged(),
        childDelegate: ListWheelChildBuilderDelegate(
          childCount: itemCount,
          builder: (context, index) => Center(child: builder(index)),
        ),
      ),
    );
  }
}

class _PeriodButton extends StatelessWidget {
  const _PeriodButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.primary
              : AppColors.primary.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: selected ? Colors.white : AppColors.primary,
                fontWeight: FontWeight.w700,
              ),
        ),
      ),
    );
  }
}

class ReminderColorPicker extends StatelessWidget {
  const ReminderColorPicker({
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
      children: ReminderConstants.colors.map((color) {
        final isSelected = color.toARGB32() == selected.toARGB32();
        return GestureDetector(
          onTap: () => onSelected(color),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: isSelected
                  ? Border.all(color: Colors.white, width: 3)
                  : null,
            ),
            child: isSelected
                ? const Icon(Icons.check_rounded, color: Colors.white, size: 18)
                : null,
          ),
        );
      }).toList(),
    );
  }
}

class ReminderAttachmentPlaceholders extends StatelessWidget {
  const ReminderAttachmentPlaceholders({
    super.key,
    this.hasImage = false,
    this.hasVoice = false,
    this.hasPdf = false,
    this.onImageChanged,
    this.onVoiceChanged,
    this.onPdfChanged,
  });

  final bool hasImage;
  final bool hasVoice;
  final bool hasPdf;
  final ValueChanged<bool>? onImageChanged;
  final ValueChanged<bool>? onVoiceChanged;
  final ValueChanged<bool>? onPdfChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      children: [
        FilterChip(
          label: const Text('Image'),
          avatar: const Icon(Icons.image_rounded, size: 18),
          selected: hasImage,
          onSelected: onImageChanged,
        ),
        FilterChip(
          label: const Text('Voice'),
          avatar: const Icon(Icons.mic_rounded, size: 18),
          selected: hasVoice,
          onSelected: onVoiceChanged,
        ),
        FilterChip(
          label: const Text('PDF'),
          avatar: const Icon(Icons.picture_as_pdf_rounded, size: 18),
          selected: hasPdf,
          onSelected: onPdfChanged,
        ),
      ],
    );
  }
}
