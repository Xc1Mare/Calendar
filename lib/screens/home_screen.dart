import 'package:flutter/material.dart';
import '/widgets/calendar_header.dart';
import '/widgets/calendar_grid.dart';
import '/theme/app_colors.dart';

// StatefulWidget используется, т.к. дата может изменяться
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

// состояние главного экрана
class _HomeScreenState extends State<HomeScreen> {
  // текущая дата
  DateTime currentDate = DateTime.now();

  // управление датой
  void _changeMonth(int delta) {
    setState(() {
      currentDate = DateTime(currentDate.year, currentDate.month + delta);
    });
  }

  void _changeYear(int year) {
    setState(() {
      currentDate = DateTime(year, currentDate.month);
    });
  }

  void _goToToday() {
    setState(() {
      currentDate = DateTime.now();
    });
  }

  // проверка
  bool get isCurrentMonth {
    final now = DateTime.now();
    return now.year == currentDate.year && now.month == currentDate.month;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Text('Calendar'),

        actions: [
          if (!isCurrentMonth)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: GestureDetector(
                onTap: _goToToday,
                child: Center(
                  child: Text(
                    'Сегодня',
                    style: TextStyle(
                      color: AppColors.todayText,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),

      body: Column(
        children: [
          CalendarHeader(
            date: currentDate,
            onPrev: () => _changeMonth(-1),
            onNext: () => _changeMonth(1),
            onYearChanged: _changeYear,
          ),

          Expanded(child: CalendarGrid(date: currentDate)),
        ],
      ),
    );
  }
}
