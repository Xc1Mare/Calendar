class DateHelper {
  static List<DateTime?> getCalendarDays(DateTime date) {
    // переменные первого и последнего дня месяца
    final firstDayOfMonth = DateTime(date.year, date.month, 1);
    final lastDayOfMonth = DateTime(date.year, date.month + 1, 0);

    // Список для хранения всех дней календаря
    final List<DateTime?> days = [];

    // определяю с какого дня недели начинается месяц
    final int firstWeekday = firstDayOfMonth.weekday;

    // делаю сдвиг до первого дня
    for (int i = 1; i < firstWeekday; i++) {
      days.add(null);
    }

    // заполняю сетку
    for (int day = 1; day <= lastDayOfMonth.day; day++) {
      days.add(DateTime(date.year, date.month, day));
    }

    return days;
  }

  static String monthName(int month) {
    const months = [
      'Январь',
      'Февраль',
      'Март',
      'Апрель',
      'Май',
      'Июнь',
      'Июль',
      'Август',
      'Сентябрь',
      'Октябрь',
      'Ноябрь',
      'Декабрь',
    ];

    return months[month - 1];
  }

  // список лет
  static List<int> get years {
    final currentYear = DateTime.now().year;
    return List.generate(16, (index) => currentYear - 10 + index);
  }

  static const List<String> weekDays = [
    'Пн',
    'Вт',
    'Ср',
    'Чт',
    'Пт',
    'Сб',
    'Вс',
  ];
}
