import '../models/task_model.dart';

class TaskService {
  static final TaskService _instance = TaskService._internal();
  factory TaskService() => _instance;
  TaskService._internal();

  final List<TaskModel> _tasks = [];
  int _nextId = 1;

  void addTask(String title, DateTime date) {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    _tasks.add(TaskModel(
      id: '${_nextId++}',
      title: title.trim(),
      date: normalizedDate,
    ));
  }

  void removeTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
  }

  void toggleComplete(String id) {
    final task = _tasks.firstWhere((t) => t.id == id);
    task.isCompleted = !task.isCompleted;
  }

  List<TaskModel> getTasksByDate(DateTime date) {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    final dayTasks = _tasks.where((t) =>
        t.date.year == normalizedDate.year &&
        t.date.month == normalizedDate.month &&
        t.date.day == normalizedDate.day).toList();

    final pending = dayTasks.where((t) => !t.isCompleted).toList()
      ..sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));

    final completed = dayTasks.where((t) => t.isCompleted).toList()
      ..sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));

    return [...pending, ...completed];
  }

  int getTotalTasksForDate(DateTime date) {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    return _tasks.where((t) =>
        t.date.year == normalizedDate.year &&
        t.date.month == normalizedDate.month &&
        t.date.day == normalizedDate.day).length;
  }

  int getCompletedTasksForDate(DateTime date) {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    return _tasks.where((t) =>
        t.date.year == normalizedDate.year &&
        t.date.month == normalizedDate.month &&
        t.date.day == normalizedDate.day &&
        t.isCompleted).length;
  }
}
