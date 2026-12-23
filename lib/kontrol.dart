import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() => runApp(const CalculatorApp());

const primary = Color(0xFF7B55B8);
const primaryDark = Color(0xFF4A1D85);
const primaryLight = Color(0xFFE9E1FA);
const appBarColor = Color(0xFFDCCFF6);
const labelColor = Color(0xFF6B6680);

enum Operation { add, subtract, multiply, divide }

// ---------- Cubit ----------

class CalculatorState {
  const CalculatorState({this.result = '', this.error});

  final String result;
  final String? error;
}

class CalculatorCubit extends Cubit<CalculatorState> {
  CalculatorCubit() : super(const CalculatorState());

  void calculate(String first, String second, Operation operation) {
    if (first.trim().isEmpty || second.trim().isEmpty) {
      _showError('Заполните оба поля');
      return;
    }

    final a = _parse(first);
    final b = _parse(second);

    if (a == null || b == null) {
      _showError('Введите корректные числа');
      return;
    }

    if (operation == Operation.divide && b == 0) {
      _showError('На ноль делить нельзя');
      return;
    }

    final value = switch (operation) {
      Operation.add => a + b,
      Operation.subtract => a - b,
      Operation.multiply => a * b,
      Operation.divide => a / b,
    };

    emit(CalculatorState(result: _format(value)));
  }

  void _showError(String message) => emit(CalculatorState(error: message));

  // Принимает и точку, и запятую. NaN и Infinity отсекаются.
  double? _parse(String text) {
    final number = double.tryParse(text.trim().replaceAll(',', '.'));
    return number != null && number.isFinite ? number : null;
  }

  // 15.0 -> 15, а 0.1 + 0.2 -> 0.3
  String _format(double value) {
    if (value == 0) return '0';
    if (value == value.roundToDouble() && value.abs() < 1e15) {
      return value.toStringAsFixed(0);
    }
    return double.parse(value.toStringAsPrecision(12)).toString();
  }
}

// ---------- UI ----------

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Калькулятор',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: primary),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: BlocProvider(
        create: (_) => CalculatorCubit(),
        child: const CalculatorScreen(),
      ),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final _firstController = TextEditingController();
  final _secondController = TextEditingController();
  Operation? _selected;

  @override
  void dispose() {
    _firstController.dispose();
    _secondController.dispose();
    super.dispose();
  }

  void _onPressed(Operation operation) {
    // setState отвечает за подсветку кнопки, Cubit — за результат
    setState(() => _selected = operation);
    context.read<CalculatorCubit>().calculate(
          _firstController.text,
          _secondController.text,
          operation,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appBarColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: const Text(
          'Калькулятор',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  NumberField(
                    label: 'Первое число',
                    controller: _firstController,
                  ),
                  const SizedBox(height: 20),
                  NumberField(
                    label: 'Второе число',
                    controller: _secondController,
                  ),
                  const SizedBox(height: 36),
                  Row(
                    children: [
                      _button('+', Operation.add),
                      const SizedBox(width: 11),
                      _button('−', Operation.subtract),
                      const SizedBox(width: 11),
                      _button('×', Operation.multiply),
                      const SizedBox(width: 11),
                      _button('÷', Operation.divide),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            const ResultCard(),
          ],
        ),
      ),
    );
  }

  Widget _button(String symbol, Operation operation) {
    final isSelected = _selected == operation;

    return Expanded(
      child: SizedBox(
        height: 60,
        child: FilledButton(
          onPressed: () => _onPressed(operation),
          style: FilledButton.styleFrom(
            padding: EdgeInsets.zero,
            backgroundColor: isSelected ? primary : primaryLight,
            foregroundColor: isSelected ? Colors.white : primaryDark,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(symbol, style: const TextStyle(fontSize: 34)),
        ),
      ),
    );
  }
}

class NumberField extends StatelessWidget {
  const NumberField({
    super.key,
    required this.label,
    required this.controller,
  });

  final String label;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 6),
          child: Text(
            label,
            style: const TextStyle(fontSize: 15, color: labelColor),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
            signed: true,
          ),
          style: const TextStyle(fontSize: 18),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ],
    );
  }
}

class ResultCard extends StatelessWidget {
  const ResultCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 100),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: primaryLight,
        borderRadius: BorderRadius.circular(16),
      ),
      child: BlocBuilder<CalculatorCubit, CalculatorState>(
        builder: (context, state) {
          final error = state.error;

          return Column(
            children: [
              const Text(
                'Результат',
                style: TextStyle(fontSize: 15, color: labelColor),
              ),
              const SizedBox(height: 4),
              Text(
                error ?? state.result,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: error == null ? 44 : 18,
                  fontWeight: FontWeight.bold,
                  color: error == null
                      ? primaryDark
                      : Theme.of(context).colorScheme.error,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}