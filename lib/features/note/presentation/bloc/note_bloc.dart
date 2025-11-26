import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/add_note.dart';
import '../../domain/usecases/delete_note.dart';
import '../../domain/usecases/get_notes.dart';
import '../../domain/usecases/update_note.dart';
import 'note_event.dart';
import 'note_state.dart';

class NoteBloc extends Bloc<NoteEvent, NoteState> {
  final GetNotes getNotes;
  final AddNote addNote;
  final DeleteNote deleteNote;
  final UpdateNote updateNote;

  NoteBloc({
    required this.getNotes,
    required this.addNote,
    required this.deleteNote,
    required this.updateNote,
  }) : super(NoteInitial()) {
    on<LoadNotes>(_onLoadNotes);
    on<AddNoteEvent>(_onAddNote);
    on<DeleteNoteEvent>(_onDeleteNote);
    on<UpdateNoteEvent>(_onUpdateNote);
  }

  Future<void> _onLoadNotes(LoadNotes event, Emitter<NoteState> emit) async {
    emit(NoteLoading());
    final failureOrNotes = await getNotes(NoParams());
    failureOrNotes.fold(
      (failure) => emit(const NoteError('Notlar yüklenirken hata oluştu')),
      (notes) => emit(NoteLoaded(notes)),
    );
  }

  Future<void> _onAddNote(AddNoteEvent event, Emitter<NoteState> emit) async {
    emit(NoteLoading());
    final failureOrSuccess = await addNote(event.note);
    failureOrSuccess.fold(
      (failure) => emit(const NoteError('Not eklenirken hata oluştu')),
      (_) => add(LoadNotes()),
    );
  }

  Future<void> _onDeleteNote(DeleteNoteEvent event, Emitter<NoteState> emit) async {
    emit(NoteLoading());
    final failureOrSuccess = await deleteNote(event.id);
    failureOrSuccess.fold(
      (failure) => emit(const NoteError('Not silinirken hata oluştu')),
      (_) => add(LoadNotes()),
    );
  }

  Future<void> _onUpdateNote(UpdateNoteEvent event, Emitter<NoteState> emit) async {
    emit(NoteLoading());
    final failureOrSuccess = await updateNote(event.note);
    failureOrSuccess.fold(
      (failure) => emit(const NoteError('Not güncellenirken hata oluştu')),
      (_) => add(LoadNotes()),
    );
  }
}
