import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/animated_fab.dart';
import 'package:note_alarm_app/core/widgets/empty_widget.dart';
import 'package:note_alarm_app/core/widgets/modern_app_bar.dart';
import 'package:note_alarm_app/core/widgets/section_title.dart';
import 'package:note_alarm_app/features/medicine/models/medicine_model.dart';
import 'package:note_alarm_app/features/medicine/presentation/widgets/medicine_widgets.dart';
import 'package:note_alarm_app/features/medicine/providers/medicines_provider.dart';
import 'package:note_alarm_app/routes/route_names.dart';
import 'package:provider/provider.dart';

class MedicinesListScreen extends StatelessWidget {
  const MedicinesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MedicinesProvider>(
      builder: (context, provider, _) {
        final grouped = provider.groupedByTimeSlot;
        final inactive = provider.inactiveMedicines;

        return Scaffold(
          appBar: ModernAppBar(
            title: 'Medicine',
            showGradient: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () =>
                  context.canPop() ? context.pop() : context.go(RouteNames.home),
            ),
          ),
          body: provider.totalCount == 0
              ? EmptyWidget(
                  icon: Icons.medication_rounded,
                  title: 'No medicines yet',
                  subtitle: 'Add your medicines and set daily schedules',
                  actionLabel: 'Add Medicine',
                  onAction: () =>
                      context.push(RouteNames.medicineCreate),
                )
              : ListView(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  children: [
                    MedicineSummaryCard(
                      activeCount: provider.activeCount,
                      totalCount: provider.totalCount,
                      morningCount: grouped[MedicineTimeSlot.morning]!.length,
                      afternoonCount:
                          grouped[MedicineTimeSlot.afternoon]!.length,
                      nightCount: grouped[MedicineTimeSlot.night]!.length,
                    )
                        .animate()
                        .fadeIn(duration: 300.ms)
                        .slideY(begin: 0.05, end: 0),
                    const SizedBox(height: AppSpacing.xl),
                    ...MedicineTimeSlot.values.asMap().entries.map((entry) {
                      final slot = entry.value;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.xl),
                        child: TimeSlotGroup(
                          slot: slot,
                          medicines: grouped[slot]!,
                          onMedicineTap: (medicine) => context.push(
                            '${RouteNames.medicine}/${medicine.id}/edit',
                          ),
                          onToggle: (medicine) =>
                              provider.toggleActive(medicine.id),
                        )
                            .animate()
                            .fadeIn(
                              delay: Duration(milliseconds: 60 * entry.key),
                            )
                            .slideY(begin: 0.04, end: 0),
                      );
                    }),
                    if (inactive.isNotEmpty) ...[
                      const SectionTitle(title: 'Inactive'),
                      const SizedBox(height: AppSpacing.sm),
                      ...inactive.asMap().entries.map((entry) {
                        final medicine = entry.value;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.md),
                          child: MedicineCard(
                            medicine: medicine,
                            onTap: () => context.push(
                              '${RouteNames.medicine}/${medicine.id}/edit',
                            ),
                            onToggle: () =>
                                provider.toggleActive(medicine.id),
                            onDelete: () =>
                                provider.deleteMedicine(medicine.id),
                          )
                              .animate()
                              .fadeIn(
                                delay: Duration(milliseconds: 40 * entry.key),
                              ),
                        );
                      }),
                    ],
                    const SizedBox(height: AppSpacing.xxl),
                  ],
                ),
          floatingActionButton: AnimatedFab(
            onPressed: () => context.push(RouteNames.medicineCreate),
            tooltip: 'Add Medicine',
          ),
        );
      },
    );
  }
}
