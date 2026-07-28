import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/app_bottom_sheet.dart';
import 'package:note_alarm_app/core/widgets/app_snack_bar.dart';
import 'package:note_alarm_app/core/widgets/confirmation_dialog.dart';
import 'package:note_alarm_app/core/widgets/custom_text_field.dart';
import 'package:note_alarm_app/core/widgets/modern_app_bar.dart';
import 'package:note_alarm_app/core/widgets/section_title.dart';
import 'package:note_alarm_app/features/alarm/models/alarm_model.dart';
import 'package:note_alarm_app/features/alarm/presentation/widgets/alarm_widgets.dart';
import 'package:note_alarm_app/features/alarm/providers/alarms_provider.dart';
import 'package:note_alarm_app/features/notes/providers/notes_provider.dart';
import 'package:note_alarm_app/features/reminder/presentation/widgets/reminder_widgets.dart';
import 'package:provider/provider.dart';

class AlarmEditorScreen extends StatefulWidget {
  const AlarmEditorScreen({
    super.key,
    this.alarmId,
    this.linkedNoteId,
  });

  final String? alarmId;
  final String? linkedNoteId;

  bool get isEditing => alarmId != null;

  @override
  State<AlarmEditorScreen> createState() => _AlarmEditorScreenState();
}

class _AlarmEditorScreenState extends State<AlarmEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _labelController;

  late TimeOfDay _selectedTime;
  late List<int> _repeatDays;
  late String _tone;
  late bool _vibrationEnabled;
  late int _snoozeMinutes;
  late bool _mathChallengeEnabled;
  late bool _customRepeat;
  String? _linkedNoteId;

  @override
  void initState() {
    super.initState();
    final alarm = widget.alarmId != null
        ? context.read<AlarmsProvider>().getById(widget.alarmId!)
        : null;

    _labelController = TextEditingController(text: alarm?.label ?? '');
    _selectedTime = alarm?.time ?? const TimeOfDay(hour: 7, minute: 0);
    _repeatDays = List.from(alarm?.repeatDays ?? AlarmWeekday.all);
    _tone = alarm?.tone ?? 'Default';
    _vibrationEnabled = alarm?.vibrationEnabled ?? true;
    _snoozeMinutes = alarm?.snoozeMinutes ?? 10;
    _mathChallengeEnabled = alarm?.mathChallengeEnabled ?? false;
    _customRepeat = alarm?.customRepeat ?? false;
    _linkedNoteId = alarm?.linkedNoteId ?? widget.linkedNoteId;
  }

  @override
  void dispose() {
    _labelController.dispose();
    super.dispose();
  }

  String? _linkedNoteTitle(BuildContext context) {
    if (_linkedNoteId == null) return null;
    return context.read<NotesProvider>().getById(_linkedNoteId!)?.title;
  }

  Future<void> _pickNote() async {
    final notes = context.read<NotesProvider>().notes;
    final selected = await AppBottomSheet.show<String>(
      context: context,
      title: 'Link to Note',
      child: ListView(
        shrinkWrap: true,
        children: [
          ListTile(
            leading: const Icon(Icons.link_off_rounded),
            title: const Text('No linked note'),
            onTap: () => Navigator.pop(context, ''),
          ),
          ...notes.map(
            (note) => ListTile(
              leading: Icon(Icons.note_rounded, color: note.color),
              title: Text(note.title),
              subtitle: Text(note.category),
              onTap: () => Navigator.pop(context, note.id),
            ),
          ),
        ],
      ),
    );

    if (!mounted || selected == null) return;
    setState(() {
      _linkedNoteId = selected.isEmpty ? null : selected;
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final provider = context.read<AlarmsProvider>();
    final label = _labelController.text.trim();

    if (widget.isEditing) {
      final existing = provider.getById(widget.alarmId!);
      if (existing == null) return;
      provider.updateAlarm(
        existing.copyWith(
          time: _selectedTime,
          label: label,
          repeatDays: _repeatDays,
          tone: _tone,
          vibrationEnabled: _vibrationEnabled,
          snoozeMinutes: _snoozeMinutes,
          mathChallengeEnabled: _mathChallengeEnabled,
          customRepeat: _customRepeat,
          linkedNoteId: _linkedNoteId,
          clearLinkedNoteId: _linkedNoteId == null,
        ),
      );
    } else {
      provider.createAlarm(
        time: _selectedTime,
        label: label,
        repeatDays: _repeatDays,
        tone: _tone,
        vibrationEnabled: _vibrationEnabled,
        snoozeMinutes: _snoozeMinutes,
        mathChallengeEnabled: _mathChallengeEnabled,
        customRepeat: _customRepeat,
        linkedNoteId: _linkedNoteId,
      );
    }

    if (mounted) {
      AppSnackBar.show(context, 'Alarm saved', isSuccess: true);
      context.pop();
    }
  }

  Future<void> _delete() async {
    if (!widget.isEditing) return;
    final confirmed = await ConfirmationDialog.show(
      context: context,
      title: 'Delete alarm?',
      message: 'This alarm will be permanently deleted.',
    );
    if (!confirmed || !mounted) return;
    context.read<AlarmsProvider>().deleteAlarm(widget.alarmId!);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final linkedTitle = _linkedNoteTitle(context);

    return Scaffold(
      appBar: ModernAppBar(
        title: widget.isEditing ? 'Edit Alarm' : 'Add Alarm',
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
            const SectionTitle(title: 'Time'),
            const SizedBox(height: AppSpacing.sm),
            ReminderTimePicker(
              selectedTime: _selectedTime,
              onTimeChanged: (t) => setState(() => _selectedTime = t),
            ),
            const SizedBox(height: AppSpacing.xl),
            CustomTextField(
              controller: _labelController,
              label: 'Label',
              hint: 'Alarm label',
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Label is required' : null,
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionTitle(title: 'Repeat'),
            const SizedBox(height: AppSpacing.sm),
            RepeatDaySelector(
              selectedDays: _repeatDays,
              onChanged: (days) => setState(() => _repeatDays = days),
            ),
            const SizedBox(height: AppSpacing.sm),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Custom repeat pattern'),
              value: _customRepeat,
              onChanged: (v) => setState(() => _customRepeat = v),
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionTitle(title: 'Link Note'),
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton.icon(
              onPressed: _pickNote,
              icon: const Icon(Icons.note_add_rounded),
              label: Text(
                linkedTitle ?? 'Select a note to link',
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionTitle(title: 'Snooze'),
            const SizedBox(height: AppSpacing.sm),
            SnoozeSelector(
              selectedMinutes: _snoozeMinutes,
              onSelected: (m) => setState(() => _snoozeMinutes = m),
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionTitle(title: 'Alarm Tone'),
            const SizedBox(height: AppSpacing.sm),
            ToneSelector(
              selectedTone: _tone,
              onSelected: (t) => setState(() => _tone = t),
            ),
            const SizedBox(height: AppSpacing.lg),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Vibration'),
              value: _vibrationEnabled,
              onChanged: (v) => setState(() => _vibrationEnabled = v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Math challenge'),
              subtitle: const Text('Solve a math problem to dismiss (UI only)'),
              value: _mathChallengeEnabled,
              onChanged: (v) => setState(() => _mathChallengeEnabled = v),
            ),
            const SizedBox(height: AppSpacing.xxl),
          ],
        ),
      ),
    );
  }
}
