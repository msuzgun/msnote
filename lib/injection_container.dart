import 'package:get_it/get_it.dart';
import 'features/note/data/datasources/note_local_data_source.dart';
import 'features/note/data/repositories/note_repository_impl.dart';
import 'features/note/domain/repositories/note_repository.dart';
import 'features/note/domain/usecases/add_note.dart';
import 'features/note/domain/usecases/delete_note.dart';
import 'features/note/domain/usecases/get_notes.dart';
import 'features/note/domain/usecases/update_note.dart';
import 'features/note/presentation/bloc/note_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Bloc
  sl.registerFactory(
    () => NoteBloc(
      getNotes: sl(),
      addNote: sl(),
      deleteNote: sl(),
      updateNote: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetNotes(sl()));
  sl.registerLazySingleton(() => AddNote(sl()));
  sl.registerLazySingleton(() => DeleteNote(sl()));
  sl.registerLazySingleton(() => UpdateNote(sl()));

  // Repository
  sl.registerLazySingleton<NoteRepository>(
    () => NoteRepositoryImpl(localDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<NoteLocalDataSource>(
    () => NoteLocalDataSourceImpl(),
  );
}
