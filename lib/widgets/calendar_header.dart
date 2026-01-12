import 'package:flutter/material.dart';
import '/services/date_helper.dart';
import '/theme/app_colors.dart';

class CalendarHeader extends StatelessWidget {
  final DateTime date;
  final VoidCallback onPrev;
  final VoidCallback onNext;
  final Function(int) onYearChanged;

  // конструктор шапки
  const CalendarHeader({
    super.key,
    required this.date,
    required this.onPrev,
    required this.onNext,
    required this.onYearChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(onPressed: onPrev, icon: const Icon(Icons.arrow_left)),

          Column(
            children: [
              Text(
                DateHelper.monthName(date.month),
                style: const TextStyle(
                  color: AppColors.headerText,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // чписок лет
              DropdownButton<int>(
                // текущий год
                value: date.year,

                dropdownColor: AppColors.surface,

                // обрабатываю выбор нового года
                onChanged: (value) {
                  if (value != null) {
                    onYearChanged(value);
                  }
                },

                // сам выпадающий список
                items: DateHelper.years
                    .map(
                      (year) => DropdownMenuItem<int>(
                        value: year,
                        child: Text(
                          year.toString(),
                          style: const TextStyle(color: AppColors.textPrimary),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),

          IconButton(onPressed: onNext, icon: const Icon(Icons.arrow_right)),
        ],
      ),
    );
  }
}
