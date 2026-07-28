import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/app_snack_bar.dart';
import 'package:note_alarm_app/core/widgets/confirmation_dialog.dart';
import 'package:note_alarm_app/core/widgets/custom_text_field.dart';
import 'package:note_alarm_app/core/widgets/modern_app_bar.dart';
import 'package:note_alarm_app/core/widgets/section_title.dart';
import 'package:note_alarm_app/features/notes/models/note_model.dart';
import 'package:note_alarm_app/features/notes/presentation/widgets/note_widgets.dart';
import 'package:note_alarm_app/features/notes/providers/notes_provider.dart';
import 'package:provider/provider.dart';

class NoteEditorScreen extends StatefulWidget {
  const NoteEditorScreen({super.key, this.noteId});

  final String? noteId;

  bool get isEditing => noteId != null;

  @override
  State<NoteEditorScreen> createState() => _NoteEditorScreenState();
}

class _NoteEditorScreenState extends State<NoteEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _contentController;
  late final TextEditingController _tagController;

  late String _category;
  late Color _color;
  late List<String> _tags;
  bool _isChecklist = false;

  @override
  void initState() {
    super.initState();
    final note = widget.noteId != null
        ? context.read<NotesProvider>().getById(widget.noteId!)
        : null;

    _titleController = TextEditingController(text: note?.title ?? '');
    _contentController = TextEditingController(text: note?.content ?? '');
    _tagController = TextEditingController();
    _category = note?.category ?? NoteColors.categories.first;
    _color = note?.color ?? NoteColors.presets.first;
    _tags = List.from(note?.tags ?? []);
    _isChecklist = note?.isChecklist ?? false;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _tagController.dispose();
    super.dispose();
  }

  void _addTag() {
    final tag = _tagController.text.trim();
    if (tag.isEmpty || _tags.contains(tag)) return;
    setState(() {
      _tags.add(tag);
      _tagController.clear();
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final provider = context.read<NotesProvider>();
    final title = _titleController.text.trim();
    final content = _contentController.text.trim();

    if (widget.isEditing) {
      final existing = provider.getById(widget.noteId!);
      if (existing == null) return;
      provider.updateNote(
        existing.copyWith(
          title: title,
          content: content,
          category: _category,
          tags: _tags,
          color: _color,
          isChecklist: _isChecklist,
        ),
      );
    } else {
      provider.addNote(
        title: title,
        content: content,
        category: _category,
        tags: _tags,
        color: _color,
        isChecklist: _isChecklist,
      );
    }

    if (mounted) {
      AppSnackBar.show(context, 'Note saved', isSuccess: true);
      context.pop();
    }
  }

  Future<void> _delete() async {
    if (!widget.isEditing) return;
    final confirmed = await ConfirmationDialog.show(
      context: context,
      title: 'Delete note?',
      message: 'This note will be permanently deleted.',
    );
    if (!confirmed || !mounted) return;
    context.read<NotesProvider>().deleteNote(widget.noteId!);
    context.pop();
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ModernAppBar(
        title: widget.isEditing ? 'Edit Note' : 'New Note',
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
            CustomTextField(
              controller: _titleController,
              label: 'Title',
              hint: 'Note title',
              validator: (v) {
                if (v == null || v.trim().isEmpty) {
                  return 'Title is required';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.lg),
            CustomTextField(
              controller: _contentController,
              label: 'Content',
              hint: 'Write your note...',
              maxLines: 8,
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionTitle(title: 'Color'),
            const SizedBox(height: AppSpacing.sm),
            NoteColorPicker(
              selected: _color,
              onSelected: (c) => setState(() => _color = c),
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionTitle(title: 'Category'),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              children: NoteColors.categories.map((cat) {
                final isSelected = _category == cat;
                return ChoiceChip(
                  label: Text(cat),
                  selected: isSelected,
                  onSelected: (_) => setState(() => _category = cat),
                  selectedColor: _color.withValues(alpha: 0.2),
                );
              }).toList(),
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionTitle(title: 'Tags'),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _tagController,
                    decoration: const InputDecoration(
                      hintText: 'Add tag',
                    ),
                    onSubmitted: (_) => _addTag(),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                IconButton.filled(
                  onPressed: _addTag,
                  icon: const Icon(Icons.add_rounded),
                ),
              ],
            ),
            if (_tags.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                children: _tags
                    .map(
                      (t) => NoteTagChip(
                        label: t,
                        color: _color,
                        onDeleted: () => setState(() => _tags.remove(t)),
                      ),
                    )
                    .toList(),
              ),
            ],
            const SizedBox(height: AppSpacing.xl),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Checklist note'),
              subtitle: const Text('Mark as a checklist-style note'),
              value: _isChecklist,
              onChanged: (v) => setState(() => _isChecklist = v),
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionTitle(title: 'Attachments'),
            const SizedBox(height: AppSpacing.sm),
            const NoteAttachmentPlaceholders(),
            const SizedBox(height: AppSpacing.xxl),
          ],
        ),
      ),
    );
  }
}
