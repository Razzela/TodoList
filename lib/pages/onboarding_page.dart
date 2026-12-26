import 'package:flutter/material.dart';
import '../storage/onboarding_storage.dart';
import 'home_page.dart';

class OnboardingPage extends StatefulWidget {
  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  PageController pageController = PageController();

  // номер текущей страницы (для точек)
  int currentPage = 0;

  // тексты и иконки для двух страниц
  List<String> titles = ['Все важное - по дням', 'Планы становятся делами'];

  List<String> subtitles = [
    'выбирайте дату для каждой задачи и отмечайте выполненное одним касанием',
    'Записывайте важное и держите задачи под рукой каждый день',
  ];

  List<IconData> icons = [Icons.calendar_month, Icons.checklist];

  @override
  void initState() {
    super.initState();
    // запоминаем, что онбординг открыли
    OnboardingStorage.saveViewed();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  // переход на главный экран
  void goToHome() {
    // pushReplacement: назад на онбординг вернуться нельзя
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomePage()),
    );
  }

  // точка внизу
  Widget buildDot(int index) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4),
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: currentPage == index ? Color(0xFF3478F6) : Colors.grey,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              // кнопка "Пропустить" справа сверху
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: goToHome,
                  child: Text(
                    'Пропустить',
                    style: TextStyle(fontSize: 16, color: Color(0xFF3478F6)),
                  ),
                ),
              ),
              // страницы, которые листаются
              Expanded(
                child: PageView.builder(
                  controller: pageController,
                  itemCount: titles.length,
                  onPageChanged: (index) {
                    setState(() {
                      currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        SizedBox(height: 24),
                        // вместо картинки из макета пока иконка
                        Container(
                          width: 240,
                          height: 240,
                          decoration: BoxDecoration(
                            color: Color(0xFFE3EDFF),
                            borderRadius: BorderRadius.circular(32),
                          ),
                          child: Icon(
                            icons[index],
                            size: 120,
                            color: Color(0xFF3478F6),
                          ),
                        ),
                        SizedBox(height: 40),
                        Text(
                          titles[index],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 16),
                        Text(
                          subtitles[index],
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                      ],
                    );
                  },
                ),
              ),
              // точки
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [buildDot(0), buildDot(1)],
              ),
              SizedBox(height: 24),
              // нижняя строка: "Назад" слева, "Начать" справа
              Row(
                children: [
                  // на первой странице "Назад" не показываем
                  currentPage == 0
                      ? SizedBox()
                      : TextButton.icon(
                          onPressed: () {
                            pageController.previousPage(
                              duration: Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                          icon: Icon(Icons.chevron_left, color: Colors.grey),
                          label: Text(
                            'Назад',
                            style: TextStyle(fontSize: 18, color: Colors.grey),
                          ),
                        ),
                  // пустое место толкает кнопку вправо
                  Spacer(),
                  SizedBox(
                    width: 180,
                    height: 44,
                    child: ElevatedButton(
                      onPressed: goToHome,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF3478F6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        'Начать',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
