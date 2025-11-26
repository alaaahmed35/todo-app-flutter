import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../model/task.dart';
import '../state/todo_state.dart';


class TodoCubit extends Cubit<TodoState> {
  late Box<Task> _box;

  TodoCubit() : super(TodoState.initial()) {
    _initHive();
  }

  Future<void> _initHive() async {
    await Hive.initFlutter();
    Hive.registerAdapter(TaskAdapter());
    _box = await Hive.openBox<Task>('tasks');
    _loadTasks();
  }

  void _loadTasks() {
    final tasks = _box.values.toList();
    emit(state.copyWith(tasks: tasks));
  }

  Future<void> addTask(String title) async {
    if (title.trim().isEmpty) return;
    final task = Task(title: title);
    await _box.add(task);
    _loadTasks();
  }

  Future<void> toggleTask(int index) async {
    final task = state.tasks[index];
    task.isDone = !task.isDone;
    await task.save();
    _loadTasks();
  }

  Future<void> deleteTask(int index) async {
    await state.tasks[index].delete();
    _loadTasks();
  }
}