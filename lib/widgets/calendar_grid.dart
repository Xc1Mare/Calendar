import 'package:flutter/material.dart';
import '/services/date_helper.dart';
import '/theme/app_colors.dart';

class CalendarGrid extends StatelessWidget {
  final DateTime date;
  const CalendarGrid({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    // получаю список дней
    final calendarDays = DateHelper.getCalendarDays(date);

    // получаю сегодняшний день
    final today = DateTime.now();

    return Column(
      children: [
        Row(
          children: DateHelper.weekDays.map((day) {
            return Expanded(
              child: Center(
                child: Text(
                  day,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 8),

        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
            ),
            itemCount: calendarDays.length,

            itemBuilder: (context, index) {
              // получаю дни и пустые клетки
              final day = calendarDays[index];
              if (day == null) {
                return const SizedBox.shrink();
              }

              // проверка на сегодняшний день
              final isToday =
                  day.year == today.year &&
                  day.month == today.month &&
                  day.day == today.day;

              // контейнер для одного дня календаря
              return Container(
                margin: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  // подсвечиваю сегодняшнее число
                  color: isToday
                      ? AppColors.todayBackground
                      : AppColors.surface,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    day.day.toString(),
                    style: TextStyle(
                      color: isToday ? AppColors.todayText : AppColors.dayText,
                      fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
