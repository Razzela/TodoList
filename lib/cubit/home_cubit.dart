import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit()
      : super(HomeState(tasks: [], doneList: [], status: SaveStatus.none));

  void addTask(String text) {
    String title = text.trim();

    // если поле пустое, задачу не сохраняем, сообщаем об ошибке
    if (title.isEmpty) {
      emit(HomeState(
        tasks: state.tasks,
        doneList: state.doneList,
        status: SaveStatus.error,
      ));
      return;
    }

    // копируем старые списки и добавляем новую задачу в начало
    List<String> newTasks = List.from(state.tasks);
    List<bool> newDone = List.from(state.doneList);
    newTasks.insert(0, title);
    newDone.insert(0, false);

    emit(HomeState(
      tasks: newTasks,
      doneList: newDone,
      status: SaveStatus.success,
    ));
  }

  // ставим или снимаем галочку
  void toggleTask(int index) {
    List<bool> newDone = List.from(state.doneList);
    newDone[index] = !newDone[index];

    emit(HomeState(
      tasks: state.tasks,
      doneList: newDone,
      status: SaveStatus.none,
    ));
  }
}