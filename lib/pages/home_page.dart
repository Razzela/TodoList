import 'package:flutter/material.dart';
import '../widgets/task_card.dart';
import 'add_page.dart';
import 'settings_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // список задач
  List<String> tasks = [];

  // список галочек, один элемент на каждую задачу
  List<bool> doneList = [];

  // дата для карточки
  String getDate() {
    DateTime now = DateTime.now();
    String day = now.day.toString().padLeft(2, '0');
    String month = now.month.toString().padLeft(2, '0');
    String year = (now.year % 100).toString();
    return '$day.$month.$year';
  }

  // эту функцию мы отдадим на экран добавления
  // она добавляет новую задачу в начало списка
  void addTask(String newTask) {
    setState(() {
      tasks.insert(0, newTask);
      doneList.insert(0, false);
    });
  }

  // открываем экран добавления и передаем ему функцию addTask
  void openAddPage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddPage(onSave: addTask)),
    );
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
        //иконка настроек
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
              child: tasks.isEmpty
                  ? Center(
                      child: Text(
                        'Задач пока нет',
                        style: TextStyle(fontSize: 20, color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: tasks.length,
                      itemBuilder: (context, index) {
                        return TaskCard(
                          title: tasks[index],
                          date: getDate(),
                          isDone: doneList[index],
                          onTap: () {
                            setState(() {
                              doneList[index] = !doneList[index];
                            });
                          },
                        );
                      },
                    ),
            ),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: openAddPage,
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
