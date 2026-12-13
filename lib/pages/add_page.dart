import 'package:flutter/material.dart';

class AddPage extends StatefulWidget {
  // функция, которую нам передал главный экран
  final Function(String) onSave;

  AddPage({required this.onSave});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void saveTask() {
    String text = controller.text.trim();

    // пустую задачу не сохраняем
    if (text.isEmpty) {
      return;
    }

    // отправляем текст на главный экран
    widget.onSave(text);

    // возвращаемся назад
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEDEDF2),
      appBar: AppBar(
        backgroundColor: Color(0xFFEDEDF2),
        centerTitle: true,
        title: Text(
          'Новая задача',
          style: TextStyle(fontSize: 28, color: Colors.black),
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: Colors.grey),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              style: TextStyle(fontSize: 20),
              decoration: InputDecoration(
                hintText: 'введите название задачи',
                hintStyle: TextStyle(color: Colors.grey[700], fontSize: 20),
                filled: true,
                fillColor: Color(0xFFDADADA),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 24,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.black),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.black),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.black, width: 2),
                ),
              ),
            ),
            Spacer(),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: saveTask,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF3478F6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Сохранить',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
