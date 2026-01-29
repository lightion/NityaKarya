import 'package:get_it/get_it.dart';
import 'package:nitya_karya/features/todos/data/datasources/todo_local_data_source.dart';
import 'package:nitya_karya/features/todos/domain/repositories/todo_repository.dart';
import 'package:nitya_karya/features/todos/domain/repositories/todo_repository_impl.dart';
import 'package:nitya_karya/features/todos/domain/usecases/get_todos_usecase.dart';
import 'package:nitya_karya/features/todos/domain/usecases/save_todos_usecase.dart';
import 'package:nitya_karya/features/todos/presentation/bloc/todo_list_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Domain Layer
  sl.registerLazySingleton(() => GetTodosUsecase(sl()));
  sl.registerLazySingleton(() => SaveTodosUsecase(sl()));

  sl.registerLazySingleton<TodoRepository>(
    () => TodoRepositoryImpl(localDataSource: sl()),
  );

  sl.registerLazySingleton<TodoLocalDataSource>(
    () => TodoLocalDataSourceImpl(sharedPreferences: sl()),
  );
  // External
  final sharedPrefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPrefs);

  // Presentation -> BLoC
  sl.registerFactory<TodoListBloc>(
    () => TodoListBloc(getTodosUsecase: sl<GetTodosUsecase>(), saveTodosUsecase: sl<SaveTodosUsecase>()),
  );
}
