import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/app_snack_bar.dart';
import 'package:note_alarm_app/core/widgets/confirmation_dialog.dart';
import 'package:note_alarm_app/core/widgets/custom_text_field.dart';
import 'package:note_alarm_app/core/widgets/modern_app_bar.dart';
import 'package:note_alarm_app/core/widgets/section_title.dart';
import 'package:note_alarm_app/features/reminder/models/reminder_model.dart';
import 'package:note_alarm_app/features/reminder/presentation/widgets/reminder_widgets.dart';
import 'package:note_alarm_app/features/reminder/providers/reminders_provider.dart';
import 'package:provider/provider.dart';

class ReminderEditorScreen extends StatefulWidget {
  const ReminderEditorScreen({super.key, this.reminderId});

  final String? reminderId;

  bool get isEditing => reminderId != null;

  @override
  State<ReminderEditorScreen> createState() => _ReminderEditorScreenState();
}

class _ReminderEditorScreenState extends State<ReminderEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _locationController;

  late DateTime _selectedDate;
  late TimeOfDay _selectedTime;
  late ReminderRepeat _repeat;
  late ReminderPriority _priority;
  late String _category;
  late Color _color;
  late bool _notificationEnabled;
  late bool _hasImage;
  late bool _hasVoice;
  late bool _hasPdf;

  @override
  void initState() {
    super.initState();
    final reminder = widget.reminderId != null
        ? context.read<RemindersProvider>().getById(widget.reminderId!)
        : null;

    final now = DateTime.now();
    _titleController = TextEditingController(text: reminder?.title ?? '');
    _descriptionController =
        TextEditingController(text: reminder?.description ?? '');
    _locationController =
        TextEditingController(text: reminder?.location ?? '');
    _selectedDate = reminder?.dateTime ?? now;
    _selectedTime = reminder?.time ?? TimeOfDay.fromDateTime(now);
    _repeat = reminder?.repeat ?? ReminderRepeat.none;
    _priority = reminder?.priority ?? ReminderPriority.medium;
    _category = reminder?.category ?? ReminderConstants.categories.first;
    _color = reminder?.color ?? ReminderConstants.colors.first;
    _notificationEnabled = reminder?.notificationEnabled ?? true;
    _hasImage = reminder?.hasImage ?? false;
    _hasVoice = reminder?.hasVoice ?? false;
    _hasPdf = reminder?.hasPdf ?? false;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  DateTime _buildDateTime() {
    return DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final provider = context.read<RemindersProvider>();
    final dateTime = _buildDateTime();
    final location = _locationController.text.trim();

    if (widget.isEditing) {
      final existing = provider.getById(widget.reminderId!);
      if (existing == null) return;
      provider.updateReminder(
        existing.copyWith(
          title: _titleController.text.trim(),
          description: _descriptionController.text.trim(),
          dateTime: dateTime,
          repeat: _repeat,
          priority: _priority,
          category: _category,
          color: _color,
          location: location.isEmpty ? null : location,
          clearLocation: location.isEmpty,
          notificationEnabled: _notificationEnabled,
          hasImage: _hasImage,
          hasVoice: _hasVoice,
          hasPdf: _hasPdf,
        ),
      );
    } else {
      provider.createReminder(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        dateTime: dateTime,
        repeat: _repeat,
        priority: _priority,
        category: _category,
        color: _color,
        location: location.isEmpty ? null : location,
        notificationEnabled: _notificationEnabled,
        hasImage: _hasImage,
        hasVoice: _hasVoice,
        hasPdf: _hasPdf,
      );
    }

    if (mounted) {
      AppSnackBar.show(context, 'Reminder saved', isSuccess: true);
      context.pop();
    }
  }

  Future<void> _delete() async {
    if (!widget.isEditing) return;
    final confirmed = await ConfirmationDialog.show(
      context: context,
      title: 'Delete reminder?',
      message: 'This reminder will be permanently deleted.',
    );
    if (!confirmed || !mounted) return;
    context.read<RemindersProvider>().deleteReminder(widget.reminderId!);
    context.pop();
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ModernAppBar(
        title: widget.isEditing ? 'Edit Reminder' : 'Add Reminder',
        showGradient: true,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => context.pop(),
        ),
        actions: [
          if (widget.isEditing)
            IconButton(
              icon: const Icon(Icons.delete_outline_rounded,
                  color: AppColors.error),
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
              controller: _titleController,
              label: 'Title',
              hint: 'Reminder title',
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Title is required' : null,
            ),
            const SizedBox(height: AppSpacing.lg),
            CustomTextField(
              controller: _descriptionController,
              label: 'Description',
              hint: 'Add details...',
              maxLines: 4,
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionTitle(title: 'Date'),
            const SizedBox(height: AppSpacing.sm),
            ReminderDatePicker(
              selectedDate: _selectedDate,
              onDateSelected: (d) => setState(() => _selectedDate = d),
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionTitle(title: 'Time'),
            const SizedBox(height: AppSpacing.sm),
            ReminderTimePicker(
              selectedTime: _selectedTime,
              onTimeChanged: (t) => setState(() => _selectedTime = t),
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionTitle(title: 'Repeat'),
            const SizedBox(height: AppSpacing.sm),
            RepeatSelector(
              selected: _repeat,
              onSelected: (r) => setState(() => _repeat = r),
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionTitle(title: 'Priority'),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              children: ReminderPriority.values.map((p) {
                return ChoiceChip(
                  label: Text(ReminderConstants.priorityLabel(p)),
                  selected: _priority == p,
                  onSelected: (_) => setState(() => _priority = p),
                  selectedColor:
                      ReminderConstants.priorityColor(p).withValues(alpha: 0.2),
                );
              }).toList(),
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionTitle(title: 'Category'),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              children: ReminderConstants.categories.map((cat) {
                return ChoiceChip(
                  label: Text(cat),
                  selected: _category == cat,
                  onSelected: (_) => setState(() => _category = cat),
                );
              }).toList(),
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionTitle(title: 'Color Label'),
            const SizedBox(height: AppSpacing.sm),
            ReminderColorPicker(
              selected: _color,
              onSelected: (c) => setState(() => _color = c),
            ),
            const SizedBox(height: AppSpacing.xl),
            CustomTextField(
              controller: _locationController,
              label: 'Location',
              hint: 'Add location (optional)',
              prefixIcon: const Icon(Icons.location_on_outlined),
            ),
            const SizedBox(height: AppSpacing.lg),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Notification'),
              subtitle: const Text('Enable reminder notification'),
              value: _notificationEnabled,
              onChanged: (v) => setState(() => _notificationEnabled = v),
            ),
            const SizedBox(height: AppSpacing.lg),
            const SectionTitle(title: 'Attachments'),
            const SizedBox(height: AppSpacing.sm),
            ReminderAttachmentPlaceholders(
              hasImage: _hasImage,
              hasVoice: _hasVoice,
              hasPdf: _hasPdf,
              onImageChanged: (v) => setState(() => _hasImage = v),
              onVoiceChanged: (v) => setState(() => _hasVoice = v),
              onPdfChanged: (v) => setState(() => _hasPdf = v),
            ),
            const SizedBox(height: AppSpacing.xxl),
          ],
        ),
      ),
    );
  }
}
