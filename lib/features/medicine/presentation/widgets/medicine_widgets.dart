import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/glass_card.dart';
import 'package:note_alarm_app/features/medicine/models/medicine_model.dart';

class MealTimingSelector extends StatelessWidget {
  const MealTimingSelector({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final MealTiming selected;
  final ValueChanged<MealTiming> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: MealTiming.values.map((timing) {
        final isSelected = timing == selected;
        return ChoiceChip(
          avatar: Icon(
            MedicineConstants.mealTimingIcon(timing),
            size: 16,
            color: isSelected ? AppColors.primary : null,
          ),
          label: Text(MedicineConstants.mealTimingLabel(timing)),
          selected: isSelected,
          onSelected: (_) => onSelected(timing),
          selectedColor: AppColors.primary.withValues(alpha: 0.15),
        );
      }).toList(),
    );
  }
}

class TimeSlotSelector extends StatelessWidget {
  const TimeSlotSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final Set<MedicineTimeSlot> selected;
  final ValueChanged<Set<MedicineTimeSlot>> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: MedicineTimeSlot.values.map((slot) {
        final isSelected = selected.contains(slot);
        final color = MedicineConstants.timeSlotColor(slot);
        return FilterChip(
          avatar: Icon(
            MedicineConstants.timeSlotIcon(slot),
            size: 16,
            color: isSelected ? color : null,
          ),
          label: Text(MedicineConstants.timeSlotLabel(slot)),
          selected: isSelected,
          onSelected: (value) {
            final next = Set<MedicineTimeSlot>.from(selected);
            if (value) {
              next.add(slot);
            } else {
              next.remove(slot);
            }
            onChanged(next);
          },
          selectedColor: color.withValues(alpha: 0.2),
          checkmarkColor: color,
        );
      }).toList(),
    );
  }
}

class MedicineCard extends StatelessWidget {
  const MedicineCard({
    super.key,
    required this.medicine,
    required this.onTap,
    this.onToggle,
    this.onDelete,
    this.slotColor,
  });

  final Medicine medicine;
  final VoidCallback onTap;
  final VoidCallback? onToggle;
  final VoidCallback? onDelete;
  final Color? slotColor;

  @override
  Widget build(BuildContext context) {
    final color = slotColor ?? AppColors.secondary;
    final colorScheme = Theme.of(context).colorScheme;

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
              color: colorScheme.outline.withValues(alpha: 0.12),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(Icons.medication_rounded, color: color),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        medicine.name,
                        style:
                            Theme.of(context).textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: medicine.isActive
                                      ? null
                                      : colorScheme.onSurface
                                          .withValues(alpha: 0.5),
                                ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        medicine.dosage,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurface
                                  .withValues(alpha: 0.6),
                            ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Row(
                        children: [
                          Icon(
                            MedicineConstants.mealTimingIcon(
                              medicine.mealTiming,
                            ),
                            size: 14,
                            color: colorScheme.onSurface.withValues(alpha: 0.45),
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              medicine.mealTimingLabel,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: colorScheme.onSurface
                                        .withValues(alpha: 0.55),
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (onToggle != null)
                  Switch.adaptive(
                    value: medicine.isActive,
                    onChanged: (_) => onToggle!(),
                    activeThumbColor: AppColors.secondary,
                  ),
                if (onDelete != null)
                  IconButton(
                    icon: Icon(
                      Icons.delete_outline_rounded,
                      size: 20,
                      color: colorScheme.onSurface.withValues(alpha: 0.4),
                    ),
                    onPressed: onDelete,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TimeSlotGroup extends StatelessWidget {
  const TimeSlotGroup({
    super.key,
    required this.slot,
    required this.medicines,
    required this.onMedicineTap,
    required this.onToggle,
  });

  final MedicineTimeSlot slot;
  final List<Medicine> medicines;
  final ValueChanged<Medicine> onMedicineTap;
  final ValueChanged<Medicine> onToggle;

  @override
  Widget build(BuildContext context) {
    final color = MedicineConstants.timeSlotColor(slot);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                MedicineConstants.timeSlotIcon(slot),
                color: color,
                size: 20,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    MedicineConstants.timeSlotLabel(slot),
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  Text(
                    MedicineConstants.timeSlotSubtitle(slot),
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
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '${medicines.length}',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        if (medicines.isEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.lg),
            child: Text(
              'No medicines scheduled',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.45),
                  ),
            ),
          )
        else
          ...medicines.map(
            (medicine) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: MedicineCard(
                medicine: medicine,
                slotColor: color,
                onTap: () => onMedicineTap(medicine),
                onToggle: () => onToggle(medicine),
              ),
            ),
          ),
      ],
    );
  }
}

class MedicineSummaryCard extends StatelessWidget {
  const MedicineSummaryCard({
    super.key,
    required this.activeCount,
    required this.totalCount,
    required this.morningCount,
    required this.afternoonCount,
    required this.nightCount,
  });

  final int activeCount;
  final int totalCount;
  final int morningCount;
  final int afternoonCount;
  final int nightCount;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.medication_rounded,
                  color: AppColors.secondary,
                  size: 20,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Today\'s Schedule',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    Text(
                      '$activeCount of $totalCount medicines active',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context)
                                .colorScheme
                                .onSurface
                                .withValues(alpha: 0.6),
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              _SlotStat(
                label: 'Morning',
                count: morningCount,
                color: MedicineConstants.timeSlotColor(
                  MedicineTimeSlot.morning,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              _SlotStat(
                label: 'Afternoon',
                count: afternoonCount,
                color: MedicineConstants.timeSlotColor(
                  MedicineTimeSlot.afternoon,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              _SlotStat(
                label: 'Night',
                count: nightCount,
                color: MedicineConstants.timeSlotColor(
                  MedicineTimeSlot.night,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SlotStat extends StatelessWidget {
  const _SlotStat({
    required this.label,
    required this.count,
    required this.color,
  });

  final String label;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.md,
          horizontal: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              '$count',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: color,
                  ),
            ),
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
        ),
      ),
    );
  }
}
