import 'dart:async';

import 'package:flutter/material.dart';
import 'package:note_alarm_app/features/notes/data/note_repository.dart';
import 'package:note_alarm_app/features/notes/models/note_model.dart';
import 'package:uuid/uuid.dart';

class NotesProvider extends ChangeNotifier {
  NotesProvider({
    List<Note>? initialNotes,
    NoteRepository? repository,
  }) : _repository = repository {
    if (initialNotes != null) {
      _notes.addAll(initialNotes);
    } else if (repository == null) {
      _notes.addAll(_seedNotes);
    }
  }

  static const _uuid = Uuid();

  final NoteRepository? _repository;
  final List<Note> _notes = [];
  String _searchQuery = '';
  NoteFilter _filter = NoteFilter.all;
  NoteSort _sort = NoteSort.recentlyUpdated;
  bool _isGridView = false;
  bool _isLoading = false;
  String? _errorMessage;

  String get searchQuery => _searchQuery;
  NoteFilter get filter => _filter;
  NoteSort get sort => _sort;
  bool get isGridView => _isGridView;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// Active notes ignoring list-screen search/filter (for global search).
  List<Note> get searchableNotes => _notes
      .where((n) => !n.isArchived && !n.isTrashed)
      .toList();

  /// Active notes (excludes archived + trashed).
  List<Note> get notes {
    var result = _notes
        .where((n) => !n.isArchived && !n.isTrashed)
        .toList();

    switch (_filter) {
      case NoteFilter.pinned:
        result = result.where((n) => n.isPinned).toList();
      case NoteFilter.favorite:
        result = result.where((n) => n.isFavorite).toList();
      case NoteFilter.recent:
        final weekAgo = DateTime.now().subtract(const Duration(days: 7));
        result = result.where((n) => n.updatedAt.isAfter(weekAgo)).toList();
      case NoteFilter.all:
        break;
    }

    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      result = result.where((n) {
        return n.title.toLowerCase().contains(q) ||
            n.content.toLowerCase().contains(q) ||
            n.category.toLowerCase().contains(q) ||
            n.tags.any((t) => t.toLowerCase().contains(q));
      }).toList();
    }

    _applySort(result);
    return result;
  }

  List<Note> get archivedNotes {
    var result = _notes.where((n) => n.isArchived && !n.isTrashed).toList();
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      result = result
          .where(
            (n) =>
                n.title.toLowerCase().contains(q) ||
                n.content.toLowerCase().contains(q),
          )
          .toList();
    }
    _applySort(result);
    return result;
  }

  List<Note> get trashedNotes {
    var result = _notes.where((n) => n.isTrashed).toList();
    _applySort(result);
    return result;
  }

  int get totalCount =>
      _notes.where((n) => !n.isArchived && !n.isTrashed).length;

  int get pinnedCount => _notes
      .where((n) => !n.isArchived && !n.isTrashed && n.isPinned)
      .length;

  List<Note> get recentNotes {
    final result = _notes
        .where((n) => !n.isArchived && !n.isTrashed)
        .toList();
    result.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return result.take(4).toList();
  }

  Note? getById(String id) {
    try {
      return _notes.firstWhere((n) => n.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> load() async {
    final repo = _repository;
    if (repo == null) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await repo.getAll();
    result.when(
      success: (items) {
        _notes
          ..clear()
          ..addAll(items);
        _isLoading = false;
        notifyListeners();
      },
      failure: (failure) {
        _isLoading = false;
        _errorMessage = failure.message;
        notifyListeners();
      },
    );
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setFilter(NoteFilter filter) {
    _filter = filter;
    notifyListeners();
  }

  void setSort(NoteSort sort) {
    if (_sort == sort) return;
    _sort = sort;
    notifyListeners();
  }

  void toggleViewMode() {
    _isGridView = !_isGridView;
    notifyListeners();
  }

  Note addNote({
    required String title,
    required String content,
    required String category,
    required List<String> tags,
    required Color color,
    bool isChecklist = false,
    bool hasRichText = false,
    bool hasImage = false,
    bool hasVoice = false,
    bool hasPdf = false,
    String? imagePath,
    String? voicePath,
    String? pdfPath,
  }) {
    final now = DateTime.now();
    final note = Note(
      id: _uuid.v4(),
      title: title,
      content: content,
      category: category,
      tags: tags,
      color: color,
      createdAt: now,
      updatedAt: now,
      isChecklist: isChecklist,
      hasRichText: hasRichText,
      hasImage: hasImage,
      hasVoice: hasVoice,
      hasPdf: hasPdf,
      imagePath: imagePath,
      voicePath: voicePath,
      pdfPath: pdfPath,
    );
    _notes.insert(0, note);
    notifyListeners();
    unawaited(_persist(note));
    return note;
  }

  void updateNote(Note note) {
    final index = _notes.indexWhere((n) => n.id == note.id);
    if (index == -1) return;
    final updated = note.copyWith(updatedAt: DateTime.now());
    _notes[index] = updated;
    notifyListeners();
    unawaited(_persist(updated));
  }

  /// Permanent delete (matches current editor confirmation copy).
  void deleteNote(String id) {
    _notes.removeWhere((n) => n.id == id);
    notifyListeners();
    unawaited(_deletePersisted(id));
  }

  void moveToTrash(String id) {
    _updateById(
      id,
      (n) => n.copyWith(
        isTrashed: true,
        trashedAt: DateTime.now(),
        isArchived: false,
      ),
    );
  }

  void restoreFromTrash(String id) {
    _updateById(
      id,
      (n) => n.copyWith(
        isTrashed: false,
        clearTrashedAt: true,
      ),
    );
  }

  void archiveNote(String id) {
    _updateById(
      id,
      (n) => n.copyWith(isArchived: true, isTrashed: false),
    );
  }

  void restoreFromArchive(String id) {
    _updateById(id, (n) => n.copyWith(isArchived: false));
  }

  void togglePin(String id) {
    _updateById(id, (n) => n.copyWith(isPinned: !n.isPinned));
  }

  void toggleFavorite(String id) {
    _updateById(id, (n) => n.copyWith(isFavorite: !n.isFavorite));
  }

  void toggleLock(String id) {
    _updateById(id, (n) => n.copyWith(isLocked: !n.isLocked));
  }

  void setAttachmentFlags({
    required String id,
    bool? hasImage,
    bool? hasVoice,
    bool? hasPdf,
    bool? hasRichText,
    String? imagePath,
    String? voicePath,
    String? pdfPath,
  }) {
    _updateById(
      id,
      (n) => n.copyWith(
        hasImage: hasImage,
        hasVoice: hasVoice,
        hasPdf: hasPdf,
        hasRichText: hasRichText,
        imagePath: imagePath,
        voicePath: voicePath,
        pdfPath: pdfPath,
      ),
    );
  }

  void _updateById(String id, Note Function(Note) transform) {
    final index = _notes.indexWhere((n) => n.id == id);
    if (index == -1) return;
    final updated =
        transform(_notes[index]).copyWith(updatedAt: DateTime.now());
    _notes[index] = updated;
    notifyListeners();
    unawaited(_persist(updated));
  }

  void _applySort(List<Note> list) {
    switch (_sort) {
      case NoteSort.recentlyUpdated:
        list.sort((a, b) {
          if (a.isPinned != b.isPinned) return a.isPinned ? -1 : 1;
          return b.updatedAt.compareTo(a.updatedAt);
        });
      case NoteSort.recentlyAdded:
        list.sort((a, b) {
          if (a.isPinned != b.isPinned) return a.isPinned ? -1 : 1;
          return b.createdAt.compareTo(a.createdAt);
        });
      case NoteSort.titleAsc:
        list.sort((a, b) {
          if (a.isPinned != b.isPinned) return a.isPinned ? -1 : 1;
          return a.title.toLowerCase().compareTo(b.title.toLowerCase());
        });
      case NoteSort.titleDesc:
        list.sort((a, b) {
          if (a.isPinned != b.isPinned) return a.isPinned ? -1 : 1;
          return b.title.toLowerCase().compareTo(a.title.toLowerCase());
        });
    }
  }

  Future<void> _persist(Note note) async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.upsert(note);
    result.when(
      success: (_) {},
      failure: (failure) {
        _errorMessage = failure.message;
        notifyListeners();
        debugPrint('Note persist failed: ${failure.message}');
      },
    );
  }

  Future<void> _deletePersisted(String id) async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.delete(id);
    result.when(
      success: (_) {},
      failure: (failure) {
        _errorMessage = failure.message;
        notifyListeners();
      },
    );
  }

  static List<Note> get _seedNotes => [
        Note(
          id: 'note-1',
          title: 'Product roadmap ideas',
          content:
              'Q3 features: habit tracker, expense module, medicine reminders.\n\n'
              'Focus on offline-first UX and smooth animations.',
          category: 'Work',
          tags: ['roadmap', 'planning'],
          color: NoteColors.presets[0],
          createdAt: DateTime.now().subtract(const Duration(days: 2)),
          updatedAt: DateTime.now().subtract(const Duration(hours: 2)),
          isPinned: true,
          isFavorite: true,
        ),
        Note(
          id: 'note-2',
          title: 'Meeting notes — Sprint 12',
          content:
              'Action items:\n- Finalize dashboard design\n- Review PR #42\n'
              '- Update documentation',
          category: 'Work',
          tags: ['meeting', 'sprint'],
          color: NoteColors.presets[1],
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
          updatedAt: DateTime.now().subtract(const Duration(hours: 5)),
          isChecklist: true,
        ),
        Note(
          id: 'note-3',
          title: 'Grocery list',
          content: 'Milk, eggs, bread, coffee beans, olive oil, tomatoes.',
          category: 'Shopping',
          tags: ['groceries'],
          color: NoteColors.presets[2],
          createdAt: DateTime.now().subtract(const Duration(days: 3)),
          updatedAt: DateTime.now().subtract(const Duration(days: 1)),
          isChecklist: true,
        ),
        Note(
          id: 'note-4',
          title: 'Book recommendations',
          content:
              'Atomic Habits — James Clear\nDeep Work — Cal Newport\n'
              'The Pragmatic Programmer',
          category: 'Personal',
          tags: ['books', 'reading'],
          color: NoteColors.presets[3],
          createdAt: DateTime.now().subtract(const Duration(days: 5)),
          updatedAt: DateTime.now().subtract(const Duration(days: 2)),
          isFavorite: true,
        ),
        Note(
          id: 'note-5',
          title: 'App feature brainstorm',
          content:
              'Voice notes placeholder, PDF attachments, rich text editor, '
              'color-coded categories, locked notes with PIN.',
          category: 'Ideas',
          tags: ['features', 'brainstorm'],
          color: NoteColors.presets[4],
          createdAt: DateTime.now().subtract(const Duration(days: 4)),
          updatedAt: DateTime.now().subtract(const Duration(hours: 12)),
          hasRichText: true,
        ),
        Note(
          id: 'note-6',
          title: 'Travel checklist',
          content:
              'Passport, charger, headphones, notebook, sunscreen, '
              'comfortable shoes.',
          category: 'Personal',
          tags: ['travel'],
          color: NoteColors.presets[5],
          createdAt: DateTime.now().subtract(const Duration(days: 10)),
          updatedAt: DateTime.now().subtract(const Duration(days: 3)),
          isLocked: true,
        ),
        Note(
          id: 'note-7',
          title: 'Flutter study plan',
          content:
              'Week 1: Provider & go_router\nWeek 2: Animations\n'
              'Week 3: Custom painters\nWeek 4: Performance',
          category: 'Study',
          tags: ['flutter', 'learning'],
          color: NoteColors.presets[0],
          createdAt: DateTime.now().subtract(const Duration(days: 7)),
          updatedAt: DateTime.now().subtract(const Duration(days: 1)),
          isPinned: true,
        ),
        Note(
          id: 'note-8',
          title: 'Password hints',
          content: 'Locked note — content hidden in UI preview.',
          category: 'Personal',
          tags: ['secure'],
          color: NoteColors.presets[2],
          createdAt: DateTime.now().subtract(const Duration(days: 14)),
          updatedAt: DateTime.now().subtract(const Duration(days: 6)),
          isLocked: true,
          isFavorite: true,
          hasVoice: true,
          hasImage: true,
        ),
      ];
}
