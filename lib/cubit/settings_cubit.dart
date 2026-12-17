import 'package:flutter_bloc/flutter_bloc.dart';

// состояние: false - светлая тема, true - темная тема
class SettingsCubit extends Cubit<bool> {
  // начальное состояние false
  SettingsCubit() : super(false);

  // меняем состояние на противоположное
  void changeTheme() {
    emit(!state);
  }
}
