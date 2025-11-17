import '../entities/note.dart';
import '../repositories/note_repository.dart';

class UpdateNote {
  final NoteRepository repository;

  UpdateNote(this.repository);

  /// Update an existing note
  Future<void> call(Note note) async {
    await repository.updateNote(note);
  }
}
