import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/app_snack_bar.dart';
import 'package:note_alarm_app/core/widgets/confirmation_dialog.dart';
import 'package:note_alarm_app/core/widgets/custom_text_field.dart';
import 'package:note_alarm_app/core/widgets/modern_app_bar.dart';
import 'package:note_alarm_app/core/widgets/section_title.dart';
import 'package:note_alarm_app/features/reminder/presentation/widgets/reminder_widgets.dart';
import 'package:note_alarm_app/features/todo/models/task_model.dart';
import 'package:note_alarm_app/features/todo/presentation/widgets/todo_widgets.dart';
import 'package:note_alarm_app/features/todo/providers/tasks_provider.dart';
import 'package:provider/provider.dart';

class TaskEditorScreen extends StatefulWidget {
  const TaskEditorScreen({super.key, this.taskId});

  final String? taskId;

  bool get isEditing => taskId != null;

  @override
  State<TaskEditorScreen> createState() => _TaskEditorScreenState();
}

class _TaskEditorScreenState extends State<TaskEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;

  late TaskPriority _priority;
  late String _category;
  late DateTime? _dueDate;
  late TimeOfDay? _dueTime;
  late double _progress;
  late bool _hasDueDate;

  @override
  void initState() {
    super.initState();
    final task = widget.taskId != null
        ? context.read<TasksProvider>().getById(widget.taskId!)
        : null;

    _titleController = TextEditingController(text: task?.title ?? '');
    _priority = task?.priority ?? TaskPriority.medium;
    _category = task?.category ?? TaskConstants.categories.first;
    _dueDate = task?.dueDate;
    _dueTime = task?.dueDate != null
        ? TimeOfDay.fromDateTime(task!.dueDate!)
        : const TimeOfDay(hour: 12, minute: 0);
    _progress = task?.progress ?? 0;
    _hasDueDate = task?.dueDate != null;
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  DateTime? _buildDueDateTime() {
    if (!_hasDueDate || _dueDate == null) return null;
    final time = _dueTime ?? const TimeOfDay(hour: 12, minute: 0);
    return DateTime(
      _dueDate!.year,
      _dueDate!.month,
      _dueDate!.day,
      time.hour,
      time.minute,
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final provider = context.read<TasksProvider>();
    final dueDateTime = _buildDueDateTime();

    if (widget.isEditing) {
      final existing = provider.getById(widget.taskId!);
      if (existing == null) return;
      provider.updateTask(
        existing.copyWith(
          title: _titleController.text.trim(),
          priority: _priority,
          category: _category,
          dueDate: dueDateTime,
          clearDueDate: !_hasDueDate,
          progress: _progress,
        ),
      );
    } else {
      provider.createTask(
        title: _titleController.text.trim(),
        priority: _priority,
        category: _category,
        dueDate: dueDateTime,
        progress: _progress,
      );
    }

    if (mounted) {
      AppSnackBar.show(
        context,
        widget.isEditing ? 'Task updated' : 'Task created',
      );
      context.pop();
    }
  }

  Future<void> _delete() async {
    final confirmed = await ConfirmationDialog.show(
      context: context,
      title: 'Delete task?',
      message: 'This task will be permanently deleted.',
    );
    if (!confirmed || !mounted) return;

    context.read<TasksProvider>().deleteTask(widget.taskId!);
    if (mounted) {
      AppSnackBar.show(context, 'Task deleted');
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ModernAppBar(
        title: widget.isEditing ? 'Edit Task' : 'New Task',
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
              label: 'Task title',
              hint: 'What needs to be done?',
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a title';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionTitle(title: 'Priority'),
            TaskPrioritySelector(
              selected: _priority,
              onSelected: (p) => setState(() => _priority = p),
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionTitle(title: 'Category'),
            TaskCategorySelector(
              selected: _category,
              onSelected: (c) => setState(() => _category = c),
            ),
            const SizedBox(height: AppSpacing.xl),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Set due date'),
              subtitle: const Text('Add a deadline for this task'),
              value: _hasDueDate,
              activeThumbColor: AppColors.primary,
              onChanged: (value) {
                setState(() {
                  _hasDueDate = value;
                  _dueDate ??= DateTime.now();
                });
              },
            ),
            if (_hasDueDate) ...[
              const SizedBox(height: AppSpacing.md),
              ReminderDatePicker(
                selectedDate: _dueDate ?? DateTime.now(),
                onDateSelected: (date) => setState(() => _dueDate = date),
              ),
              const SizedBox(height: AppSpacing.lg),
              ReminderTimePicker(
                selectedTime: _dueTime ?? const TimeOfDay(hour: 12, minute: 0),
                onTimeChanged: (time) => setState(() => _dueTime = time),
              ),
            ],
            const SizedBox(height: AppSpacing.xl),
            const SectionTitle(title: 'Progress'),
            Row(
              children: [
                Expanded(
                  child: Slider(
                    value: _progress,
                    onChanged: (v) => setState(() => _progress = v),
                    activeColor: AppColors.primary,
                  ),
                ),
                Text(
                  '${(_progress * 100).round()}%',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxl),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.check_rounded),
              label: Text(widget.isEditing ? 'Update Task' : 'Create Task'),
            ),
          ],
        ),
      ),
    );
  }
}
