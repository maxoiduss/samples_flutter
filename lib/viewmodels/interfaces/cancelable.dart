typedef Tasks = List<WeakReference<Future>>;

abstract mixin class Cancelable {
  Tasks get cancelableTasks;

  void cancelTasks() {
    for (var task in cancelableTasks) {
      task.target?.ignore();
    }
    cancelableTasks.clear();
  }
}