import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/app_snack_bar.dart';
import 'package:note_alarm_app/core/widgets/confirmation_dialog.dart';
import 'package:note_alarm_app/core/widgets/custom_text_field.dart';
import 'package:note_alarm_app/core/widgets/modern_app_bar.dart';
import 'package:note_alarm_app/core/widgets/section_title.dart';
import 'package:note_alarm_app/features/medicine/models/medicine_model.dart';
import 'package:note_alarm_app/features/medicine/presentation/widgets/medicine_widgets.dart';
import 'package:note_alarm_app/features/medicine/providers/medicines_provider.dart';
import 'package:provider/provider.dart';

class MedicineEditorScreen extends StatefulWidget {
  const MedicineEditorScreen({super.key, this.medicineId});

  final String? medicineId;

  bool get isEditing => medicineId != null;

  @override
  State<MedicineEditorScreen> createState() => _MedicineEditorScreenState();
}

class _MedicineEditorScreenState extends State<MedicineEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _dosageController;
  late final TextEditingController _notesController;

  late Set<MedicineTimeSlot> _times;
  late MealTiming _mealTiming;
  late bool _isActive;

  @override
  void initState() {
    super.initState();
    final medicine = widget.medicineId != null
        ? context.read<MedicinesProvider>().getById(widget.medicineId!)
        : null;

    _nameController = TextEditingController(text: medicine?.name ?? '');
    _dosageController = TextEditingController(text: medicine?.dosage ?? '');
    _notesController = TextEditingController(text: medicine?.notes ?? '');
    _times = medicine != null
        ? Set<MedicineTimeSlot>.from(medicine.times)
        : {MedicineTimeSlot.morning};
    _mealTiming = medicine?.mealTiming ?? MealTiming.afterMeal;
    _isActive = medicine?.isActive ?? true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _dosageController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    if (_times.isEmpty) {
      AppSnackBar.show(context, 'Select at least one time of day');
      return;
    }

    final provider = context.read<MedicinesProvider>();
    final notes = _notesController.text.trim();

    if (widget.isEditing) {
      final existing = provider.getById(widget.medicineId!);
      if (existing == null) return;
      provider.updateMedicine(
        existing.copyWith(
          name: _nameController.text.trim(),
          dosage: _dosageController.text.trim(),
          times: _times,
          mealTiming: _mealTiming,
          isActive: _isActive,
          notes: notes.isEmpty ? null : notes,
          clearNotes: notes.isEmpty,
        ),
      );
    } else {
      provider.createMedicine(
        name: _nameController.text.trim(),
        dosage: _dosageController.text.trim(),
        times: _times,
        mealTiming: _mealTiming,
        notes: notes.isEmpty ? null : notes,
      );
    }

    if (mounted) {
      AppSnackBar.show(
        context,
        widget.isEditing ? 'Medicine updated' : 'Medicine added',
      );
      context.pop();
    }
  }

  Future<void> _delete() async {
    final confirmed = await ConfirmationDialog.show(
      context: context,
      title: 'Delete medicine?',
      message: 'This medicine schedule will be permanently deleted.',
    );
    if (!confirmed || !mounted) return;

    context.read<MedicinesProvider>().deleteMedicine(widget.medicineId!);
    if (mounted) {
      AppSnackBar.show(context, 'Medicine deleted');
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isEditing &&
        context.watch<MedicinesProvider>().getById(widget.medicineId!) ==
            null) {
      return Scaffold(
        appBar: ModernAppBar(title: 'Medicine not found'),
        body: const Center(child: Text('This medicine no longer exists.')),
      );
    }

    return Scaffold(
      appBar: ModernAppBar(
        title: widget.isEditing ? 'Edit Medicine' : 'Add Medicine',
        showGradient: true,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => context.pop(),
        ),
        actions: [
          if (widget.isEditing)
            IconButton(
              icon: const Icon(Icons.delete_outline_rounded),
              onPressed: _delete,
            ),
          TextButton(onPressed: _save, child: const Text('Save')),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            CustomTextField(
              controller: _nameController,
              label: 'Medicine name',
              hint: 'e.g. Vitamin D3',
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a name';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.lg),
            CustomTextField(
              controller: _dosageController,
              label: 'Dosage',
              hint: 'e.g. 500 mg or 1 capsule',
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter dosage';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionTitle(title: 'Time of day'),
            TimeSlotSelector(
              selected: _times,
              onChanged: (times) => setState(() => _times = times),
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionTitle(title: 'Meal timing'),
            MealTimingSelector(
              selected: _mealTiming,
              onSelected: (timing) => setState(() => _mealTiming = timing),
            ),
            const SizedBox(height: AppSpacing.xl),
            CustomTextField(
              controller: _notesController,
              label: 'Notes (optional)',
              hint: 'Special instructions...',
              maxLines: 3,
            ),
            if (widget.isEditing) ...[
              const SizedBox(height: AppSpacing.lg),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Active'),
                subtitle: const Text('Include in today\'s schedule'),
                value: _isActive,
                onChanged: (value) => setState(() => _isActive = value),
              ),
            ],
            const SizedBox(height: AppSpacing.xxl),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.check_rounded),
              label: Text(
                widget.isEditing ? 'Update Medicine' : 'Add Medicine',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
