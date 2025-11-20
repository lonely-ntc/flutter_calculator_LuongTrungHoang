import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = "0";
  double _num1 = 0;
  String _operation = "";

  // Colors
  final Color background = const Color(0xFF1C1C1C);
  final Color clearButton = const Color(0xFF963E3E);
  final Color numberButton = const Color(0xFF272727);
  final Color operatorButton = const Color(0xFF394734);
  final Color equalButton = const Color(0xFF1E5630);

  // ======== Xử lý nút ========
  void _onNumber(String text) {
    setState(() {
      if (_display == "0" || _display == "Error") _display = text;
      else _display += text;
    });
  }

  void _onDecimal() {
    setState(() {
      if (_display == "Error") _display = "0.";
      else if (!_display.contains(".")) _display += ".";
    });
  }

  void _onClear() {
    setState(() {
      _display = "0";
      _num1 = 0;
      _operation = "";
    });
  }

  void _onPlusMinus() {
    if (_display == "Error") return;
    setState(() {
      if (_display.startsWith("-")) _display = _display.substring(1);
      else if (_display != "0") _display = "-$_display";
    });
  }

  void _onPercent() {
    if (_display == "Error") return;
    setState(() {
      double val = double.tryParse(_display) ?? 0;
      _display = (val / 100).toString();
    });
  }

  void _onParenthesis(String paren) {
    if (_display == "0" || _display == "Error") _display = paren;
    else _display += paren;
  }

  // ======== Xử lý phép toán kiểu “từng bước” ========
  void _onOperation(String op) {
    setState(() {
      if (_display == "Error") return;

      double current = double.tryParse(_display) ?? 0;

      if (_operation.isEmpty) {
        // lần đầu nhấn toán tử
        _num1 = current;
      } else {
        // thực hiện phép toán trước đó
        switch (_operation) {
          case "+": _num1 += current; break;
          case "-": _num1 -= current; break;
          case "×": _num1 *= current; break;
          case "÷":
            if (current == 0) {
              _display = "Error";
              _num1 = 0;
              _operation = "";
              return;
            }
            _num1 /= current;
            break;
        }
      }

      _display = "0"; // reset để nhập số tiếp
      _operation = op; // lưu toán tử mới
    });
  }

  void _onEqual() {
    setState(() {
      if (_display == "Error") return;

      double current = double.tryParse(_display) ?? 0;

      switch (_operation) {
        case "+": _num1 += current; break;
        case "-": _num1 -= current; break;
        case "×": _num1 *= current; break;
        case "÷":
          if (current == 0) {
            _display = "Error";
            _num1 = 0;
            _operation = "";
            return;
          }
          _num1 /= current;
          break;
      }

      _display = _num1.toString();
      _operation = "";
    });
  }

  // ======== Xây dựng nút ========
  Widget _buildButton(String text, Color color) {
    return Expanded(
      child: Container(
        height: 80,
        margin: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
        child: TextButton(
          onPressed: () {
            switch (text) {
              case "C": return _onClear();
              case "+": case "-": case "×": case "÷": return _onOperation(text);
              case "=": return _onEqual();
              case ".": return _onDecimal();
              case "±": return _onPlusMinus();
              case "%": return _onPercent();
              case "()": return _onParenthesis("()");
              default: return _onNumber(text);
            }
          },
          child: Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: 22),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // Display
            Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                _display,
                style: const TextStyle(color: Colors.white, fontSize: 48),
              ),
            ),
            const SizedBox(height: 24),
            // Buttons
            Column(
              children: [
                Row(
                  children: [
                    _buildButton("C", clearButton),
                    _buildButton("()", numberButton),
                    _buildButton("%", numberButton),
                    _buildButton("÷", operatorButton),
                  ],
                ),
                Row(
                  children: [
                    _buildButton("7", numberButton),
                    _buildButton("8", numberButton),
                    _buildButton("9", numberButton),
                    _buildButton("×", operatorButton),
                  ],
                ),
                Row(
                  children: [
                    _buildButton("4", numberButton),
                    _buildButton("5", numberButton),
                    _buildButton("6", numberButton),
                    _buildButton("-", operatorButton),
                  ],
                ),
                Row(
                  children: [
                    _buildButton("1", numberButton),
                    _buildButton("2", numberButton),
                    _buildButton("3", numberButton),
                    _buildButton("+", operatorButton),
                  ],
                ),
                Row(
                  children: [
                    _buildButton("±", numberButton),
                    _buildButton("0", numberButton),
                    _buildButton(".", numberButton),
                    _buildButton("=", equalButton),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
