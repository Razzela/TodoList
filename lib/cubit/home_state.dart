// что случилось при последнем сохранении
enum SaveStatus { none, success, error }

class HomeState {
  // список задач
  List<String> tasks;

  // галочки: один элемент на каждую задачу
  List<bool> doneList;

  // результат последнего сохранения (для SnackBar)
  SaveStatus status;

  HomeState({
    required this.tasks,
    required this.doneList,
    required this.status,
  });
}