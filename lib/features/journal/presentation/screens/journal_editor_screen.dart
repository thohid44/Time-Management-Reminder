import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/app_snack_bar.dart';
import 'package:note_alarm_app/core/widgets/confirmation_dialog.dart';
import 'package:note_alarm_app/core/widgets/modern_app_bar.dart';
import 'package:note_alarm_app/features/journal/models/journal_model.dart';
import 'package:note_alarm_app/features/journal/presentation/widgets/journal_widgets.dart';
import 'package:note_alarm_app/features/journal/providers/journals_provider.dart';
import 'package:note_alarm_app/features/reminder/presentation/widgets/reminder_widgets.dart';
import 'package:provider/provider.dart';

class JournalEditorScreen extends StatefulWidget {
  const JournalEditorScreen({
    super.key,
    this.entryId,
    this.readOnly = false,
  });

  final String? entryId;
  final bool readOnly;

  bool get isEditing => entryId != null;

  @override
  State<JournalEditorScreen> createState() => _JournalEditorScreenState();
}

class _JournalEditorScreenState extends State<JournalEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _contentController;

  late DateTime _selectedDate;
  late JournalMood _mood;
  late bool _hasImage;
  late bool _hasVoice;
  late bool _readOnly;

  @override
  void initState() {
    super.initState();
    _readOnly = widget.readOnly;

    final entry = widget.entryId != null
        ? context.read<JournalsProvider>().getById(widget.entryId!)
        : null;

    _contentController = TextEditingController(text: entry?.content ?? '');
    _selectedDate = entry?.date ?? DateTime.now();
    _mood = entry?.mood ?? JournalMood.happy;
    _hasImage = entry?.hasImage ?? false;
    _hasVoice = entry?.hasVoice ?? false;
  }

  @override
  void dispose() {
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final provider = context.read<JournalsProvider>();
    final content = _contentController.text.trim();
    final dateTime = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      DateTime.now().hour,
      DateTime.now().minute,
    );

    if (widget.isEditing) {
      final existing = provider.getById(widget.entryId!);
      if (existing == null) return;
      provider.updateEntry(
        existing.copyWith(
          content: content,
          mood: _mood,
          date: dateTime,
          hasImage: _hasImage,
          hasVoice: _hasVoice,
        ),
      );
    } else {
      provider.createEntry(
        date: dateTime,
        content: content,
        mood: _mood,
        hasImage: _hasImage,
        hasVoice: _hasVoice,
      );
    }

    if (mounted) {
      AppSnackBar.show(
        context,
        widget.isEditing ? 'Entry updated' : 'Entry saved',
      );
      context.pop();
    }
  }

  Future<void> _delete() async {
    final confirmed = await ConfirmationDialog.show(
      context: context,
      title: 'Delete entry?',
      message: 'This journal entry will be permanently deleted.',
    );
    if (!confirmed || !mounted) return;

    context.read<JournalsProvider>().deleteEntry(widget.entryId!);
    if (mounted) {
      AppSnackBar.show(context, 'Entry deleted');
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final entry = widget.entryId != null
        ? context.watch<JournalsProvider>().getById(widget.entryId!)
        : null;

    if (widget.isEditing && entry == null) {
      return Scaffold(
        appBar: ModernAppBar(title: 'Entry not found'),
        body: const Center(child: Text('This journal entry no longer exists.')),
      );
    }

    return Scaffold(
      appBar: ModernAppBar(
        title: _readOnly
            ? 'Journal Entry'
            : widget.isEditing
                ? 'Edit Entry'
                : 'New Entry',
        showGradient: true,
        leading: IconButton(
          icon: Icon(_readOnly ? Icons.arrow_back_rounded : Icons.close_rounded),
          onPressed: () => context.pop(),
        ),
        actions: [
          if (widget.isEditing && !_readOnly)
            IconButton(
              icon: const Icon(Icons.delete_outline_rounded),
              onPressed: _delete,
            ),
          if (_readOnly)
            IconButton(
              icon: const Icon(Icons.edit_rounded),
              onPressed: () => setState(() => _readOnly = false),
            )
          else
            TextButton(
              onPressed: _save,
              child: const Text('Save'),
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            if (entry != null && _readOnly) ...[
              Text(
                entry.formattedDate,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                entry.formattedTime,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: 0.5),
                    ),
              ),
              const SizedBox(height: AppSpacing.xl),
            ],
            if (!_readOnly) ...[
              Text(
                DateFormat('EEEE, MMMM d, yyyy').format(_selectedDate),
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: AppSpacing.md),
              ReminderDatePicker(
                selectedDate: _selectedDate,
                onDateSelected: (date) => setState(() => _selectedDate = date),
              ),
              const SizedBox(height: AppSpacing.xl),
            ],
            JournalEditor(
              controller: _contentController,
              mood: _mood,
              onMoodChanged: (m) => setState(() => _mood = m),
              hasImage: _hasImage,
              hasVoice: _hasVoice,
              onImageToggle: (v) => setState(() => _hasImage = v),
              onVoiceToggle: (v) => setState(() => _hasVoice = v),
              readOnly: _readOnly,
            ),
            if (!_readOnly) ...[
              const SizedBox(height: AppSpacing.xxl),
              FilledButton.icon(
                onPressed: _save,
                icon: const Icon(Icons.check_rounded),
                label: Text(widget.isEditing ? 'Update Entry' : 'Save Entry'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
