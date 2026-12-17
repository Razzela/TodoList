import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/settings_cubit.dart';

class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // подключаем SettingsCubit к экрану
    return BlocProvider(
      create: (context) => SettingsCubit(),
      // BlocBuilder перерисовывает экран, когда меняется состояние
      child: BlocBuilder<SettingsCubit, bool>(
        builder: (context, isDark) {
          // цвета зависят от состояния
          Color backgroundColor = isDark ? Color(0xFF1C1C1E) : Colors.white;
          Color cardColor = isDark ? Color(0xFF2C2C2E) : Colors.white;
          Color textColor = isDark ? Colors.white : Colors.black;

          return Scaffold(
            backgroundColor: backgroundColor,
            appBar: AppBar(
              backgroundColor: backgroundColor,
              surfaceTintColor: Colors.transparent,
              centerTitle: true,
              iconTheme: IconThemeData(color: textColor),
              title: Text(
                'Настройки',
                style: TextStyle(fontSize: 28, color: textColor),
              ),
              bottom: PreferredSize(
                preferredSize: Size.fromHeight(1),
                child: Divider(height: 1, color: Colors.grey),
              ),
            ),
            body: Padding(
              padding: EdgeInsets.all(16),
              child: Align(
                alignment: Alignment.topCenter,
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 6,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Тёмная тема',
                              style: TextStyle(fontSize: 20, color: textColor),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Использовать тёмное оформление приложения',
                              style: TextStyle(fontSize: 14, color: textColor),
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: isDark,
                        activeThumbColor: Color(0xFF3478F6),
                        onChanged: (value) {
                          // просим Cubit поменять состояние
                          context.read<SettingsCubit>().changeTheme();
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
