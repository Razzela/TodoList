import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/task_card.dart';
import 'add_page.dart';
import 'settings_page.dart';


class HomePage extends StatelessWidget {
  // дата для карточки
  String getDate() {
    DateTime now = DateTime.now();
    String day = now.day.toString().padLeft(2, '0');
    String month = now.month.toString().padLeft(2, '0');
    String year = (now.year % 100).toString().padLeft(2, '0');
    return '$day.$month.$year';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEDEDF2),
      appBar: AppBar(
        backgroundColor: Color(0xFFEDEDF2),
        centerTitle: true,
        title: Text(
          'Мои задачи',
          style: TextStyle(fontSize: 28, color: Colors.black),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.settings_outlined, color: Colors.black),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SettingsPage()),
              );
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: Colors.grey),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              // BlocBuilder перерисовывает список при изменении состояния
              child: BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  if (state.tasks.isEmpty) {
                    return Center(
                      child: Text(
                        'На сегодня нет задач',
                        style: TextStyle(fontSize: 20, color: Colors.grey),
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: state.tasks.length,
                    itemBuilder: (context, index) {
                      return TaskCard(
                        title: state.tasks[index],
                        date: getDate(),
                        isDone: state.doneList[index],
                        onTap: () {
                          context.read<HomeCubit>().toggleTask(index);
                        },
                      );
                    },
                  );
                },
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AddPage()),
                  );
                },
                icon: Icon(Icons.add, color: Colors.white),
                label: Text(
                  'Добавить задачу',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF3478F6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}