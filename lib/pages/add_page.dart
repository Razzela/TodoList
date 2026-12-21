import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/app_snack_bar.dart';

// StatefulWidget оставляем только ради TextEditingController (его нужно dispose)
class AddPage extends StatefulWidget {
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

  @override
  Widget build(BuildContext context) {
    // BlocListener следит за состоянием и показывает SnackBar
    return BlocListener<HomeCubit, HomeState>(
      listener: (context, state) {
        if (state.status == SaveStatus.success) {
          showAppSnackBar(context, 'Успешно сохранено', true);
          Navigator.pop(context);
        }

        if (state.status == SaveStatus.error) {
          showAppSnackBar(context, 'Введите название задачи', false);
        }
      },
      child: Scaffold(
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
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 20, vertical: 24),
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
                  onPressed: () {
                    // отправляем текст в Cubit, он сам проверит пустоту
                    context.read<HomeCubit>().addTask(controller.text);
                  },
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
      ),
    );
  }
}