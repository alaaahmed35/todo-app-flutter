import '../../model/task.dart';


class TodoState {
  final List<Task> tasks;
  final bool isLoading;

  const TodoState({required this.tasks, this.isLoading = false});

  factory TodoState.initial() => const TodoState(tasks: []);

  TodoState copyWith({List<Task>? tasks, bool? isLoading}) {
    return TodoState(
      tasks: tasks ?? this.tasks,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}