import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFE8F5E9),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF81C784),
          foregroundColor: Colors.white,
        ),
      ),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String screen = '0';
  double firstNumber = 0;
  String operation = '';
  bool isNew = true;
  String activeButton = '';

  // округление + период
  String formatResult(double value) {
    String s = value.toStringAsFixed(6);
    s = s.replaceAll(RegExp(r'0+$'), '');
    s = s.replaceAll(RegExp(r'\.$'), '');

    if (!s.contains('.')) return s;

    String decimals = s.split('.')[1];
    for (int len = 1; len <= decimals.length ~/ 2; len++) {
      String pattern = decimals.substring(0, len);
      if (decimals.startsWith(pattern * 3)) {
        return '${s.split('.')[0]}.${pattern}($pattern)';
      }
    }
    return s;
  }

  void pressButton(String value) {
    setState(() {
      activeButton = value;

      // очистка
      if (value == 'C') {
        screen = '0';
        firstNumber = 0;
        operation = '';
        isNew = true;
        return;
      }

      // смена знака
      if (value == '±') {
        if (screen.startsWith('-')) {
          screen = screen.substring(1);
        } else if (screen != '0') {
          screen = '-$screen';
        }
        return;
      }

      // удаление
      if (value == '←') {
        if (screen.length > 1) {
          screen = screen.substring(0, screen.length - 1);
        } else {
          screen = '0';
        }
        return;
      }

      // запятая
      if (value == ',') {
        if (!screen.contains(',')) {
          screen += ',';
          isNew = false;
        }
        return;
      }

      // корень
      if (value == '√') {
        double num = double.tryParse(screen.replaceAll(',', '.')) ?? 0;
        if (num < 0) {
          screen = 'err';
          return;
        }
        screen = formatResult(sqrt(num)).replaceAll('.', ',');
        isNew = true;
        return;
      }

      // операции
      if ('+-*/^'.contains(value)) {
        firstNumber = double.tryParse(screen.replaceAll(',', '.')) ?? 0;
        operation = value;
        isNew = true;
        return;
      }

      // результат
      if (value == '=') {
        double secondNumber = double.tryParse(screen.replaceAll(',', '.')) ?? 0;
        double result = 0;

        if (operation == '+') result = firstNumber + secondNumber;
        if (operation == '-') result = firstNumber - secondNumber;
        if (operation == '*') result = firstNumber * secondNumber;

        if (operation == '/') {
          if (secondNumber == 0) {
            screen = 'err';
            return;
          }
          result = firstNumber / secondNumber;
        }

        if (operation == '^') {
          result = pow(firstNumber, secondNumber).toDouble();
        }

        screen = formatResult(result).replaceAll('.', ',');
        isNew = true;
        return;
      }

      //ввод цифр
      if (RegExp(r'\d').hasMatch(value)) {
        //меня раздражало 008
        if (isNew || screen == '0') {
          screen = value == '0' ? '0' : value;
          isNew = false;
        } else {
          screen += value;
        }
      }
    });
  }

  Widget calcButton(String text, Color color) {
    final bool active = activeButton == text;

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: active ? color.withOpacity(0.6) : color,
            padding: const EdgeInsets.symmetric(vertical: 22),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          onPressed: () => pressButton(text),
          child: Text(text, style: const TextStyle(fontSize: 22)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculator')),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              reverse: true,
              child: Text(screen, style: const TextStyle(fontSize: 36)),
            ),
          ),

          Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    calcButton('7', Colors.green[200]!),
                    calcButton('8', Colors.green[200]!),
                    calcButton('9', Colors.green[200]!),
                    calcButton('√', Colors.green[800]!),
                  ],
                ),
                Row(
                  children: [
                    calcButton('4', Colors.green[200]!),
                    calcButton('5', Colors.green[200]!),
                    calcButton('6', Colors.green[200]!),
                    calcButton('*', Colors.green[800]!),
                  ],
                ),
                Row(
                  children: [
                    calcButton('1', Colors.green[200]!),
                    calcButton('2', Colors.green[200]!),
                    calcButton('3', Colors.green[200]!),
                    calcButton('-', Colors.green[800]!),
                  ],
                ),
                Row(
                  children: [
                    calcButton('0', Colors.green[200]!),
                    calcButton('^', Colors.green[800]!),
                    calcButton('/', Colors.green[800]!),
                    calcButton('+', Colors.green[800]!),
                  ],
                ),
                Row(
                  children: [
                    calcButton('←', Colors.green),
                    calcButton(',', Colors.green),
                    calcButton('±', Colors.green),
                  ],
                ),
                Row(
                  children: [
                    calcButton('C', const Color.fromARGB(255, 221, 9, 9)),
                    calcButton('=', Colors.greenAccent[700]!),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
