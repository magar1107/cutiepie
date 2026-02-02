import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_screen.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  static const routeName = '/calculator';

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = '0';
  String _currentInput = '';
  double? _firstOperand;
  String? _operator;
  bool _shouldResetDisplay = false;

  void _onNumberPressed(String number) {
    setState(() {
      if (_shouldResetDisplay || _display == '0') {
        _display = number;
        _currentInput = number;
        _shouldResetDisplay = false;
      } else {
        _display += number;
        _currentInput += number;
      }
    });
  }

  void _onOperatorPressed(String operator) {
    setState(() {
      if (_firstOperand == null) {
        _firstOperand = double.tryParse(_display);
      } else if (_operator != null) {
        _calculate();
      }
      _operator = operator;
      _shouldResetDisplay = true;
    });
  }

  void _onEqualsPressed() {
    // Check for secret trigger "1947" before calculating
    if (_currentInput == '1947') {
      _navigateToLogin();
      return;
    }

    if (_firstOperand != null && _operator != null) {
      _calculate();
    }
  }

  void _onClearPressed() {
    setState(() {
      _display = '0';
      _currentInput = '';
      _firstOperand = null;
      _operator = null;
      _shouldResetDisplay = false;
    });
  }

  void _onDecimalPressed() {
    setState(() {
      if (!_display.contains('.')) {
        _display += '.';
        _currentInput += '.';
      }
    });
  }

  void _onPercentagePressed() {
    setState(() {
      final value = double.tryParse(_display);
      if (value != null) {
        _display = (value / 100).toString();
        _currentInput = _display;
      }
    });
  }

  void _onPlusMinusPressed() {
    setState(() {
      final value = double.tryParse(_display);
      if (value != null) {
        _display = (-value).toString();
        _currentInput = _display;
      }
    });
  }

  void _calculate() {
    if (_firstOperand == null || _operator == null) return;

    final secondOperand = double.tryParse(_display);
    if (secondOperand == null) return;

    double result;
    switch (_operator) {
      case '+':
        result = _firstOperand! + secondOperand;
        break;
      case '-':
        result = _firstOperand! - secondOperand;
        break;
      case '×':
        result = _firstOperand! * secondOperand;
        break;
      case '÷':
        result = _firstOperand! / secondOperand;
        break;
      default:
        return;
    }

    setState(() {
      _display = _formatNumber(result);
      _currentInput = _display;
      _firstOperand = null;
      _operator = null;
      _shouldResetDisplay = true;
    });
  }

  String _formatNumber(double number) {
    if (number == number.toInt()) {
      return number.toInt().toString();
    } else {
      return number.toStringAsFixed(8).replaceAll(RegExp(r'0+$'), '');
    }
  }

  void _navigateToLogin() {
    Navigator.of(context).pushReplacementNamed(LoginScreen.routeName);
  }

  Widget _buildButton({
    required String text,
    required VoidCallback onPressed,
    Color? backgroundColor,
    Color? textColor,
    bool isWide = false,
  }) {
    return Expanded(
      flex: isWide ? 2 : 1,
      child: Container(
        margin: const EdgeInsets.all(4),
        child: Material(
          color: backgroundColor ?? Colors.grey[100],
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onPressed,
            child: Container(
              height: 70,
              alignment: Alignment.center,
              child: Text(
                text,
                style: GoogleFonts.inter(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: textColor ?? Colors.black87,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFF8F0FF), // Light lavender
              Color(0xFFFDF5F0), // Light peach
              Color(0xFFFEF9F5), // Warm off-white
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Display
              Container(
                padding: const EdgeInsets.all(24),
                alignment: Alignment.centerRight,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _display,
                      style: GoogleFonts.inter(
                        fontSize: 48,
                        fontWeight: FontWeight.w300,
                        color: const Color(0xFF2D3748),
                      ),
                      textAlign: TextAlign.right,
                    ),
                    if (_operator != null && _firstOperand != null)
                      Text(
                        '${_formatNumber(_firstOperand!)} $_operator',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          color: const Color(0xFF718096),
                        ),
                      ),
                  ],
                ),
              ),

              // Buttons
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      // Row 1: AC, ±, %, ÷
                      Expanded(
                        child: Row(
                          children: [
                            _buildButton(
                              text: 'AC',
                              onPressed: _onClearPressed,
                              backgroundColor: const Color(0xFF8D7BFF),
                              textColor: Colors.white,
                            ),
                            _buildButton(
                              text: '±',
                              onPressed: _onPlusMinusPressed,
                              backgroundColor: const Color(0xFF8D7BFF),
                              textColor: Colors.white,
                            ),
                            _buildButton(
                              text: '%',
                              onPressed: _onPercentagePressed,
                              backgroundColor: const Color(0xFF8D7BFF),
                              textColor: Colors.white,
                            ),
                            _buildButton(
                              text: '÷',
                              onPressed: () => _onOperatorPressed('÷'),
                              backgroundColor: const Color(0xFF8D7BFF),
                              textColor: Colors.white,
                            ),
                          ],
                        ),
                      ),

                      // Row 2: 7, 8, 9, ×
                      Expanded(
                        child: Row(
                          children: [
                            _buildButton(
                                text: '7',
                                onPressed: () => _onNumberPressed('7')),
                            _buildButton(
                                text: '8',
                                onPressed: () => _onNumberPressed('8')),
                            _buildButton(
                                text: '9',
                                onPressed: () => _onNumberPressed('9')),
                            _buildButton(
                              text: '×',
                              onPressed: () => _onOperatorPressed('×'),
                              backgroundColor: const Color(0xFF8D7BFF),
                              textColor: Colors.white,
                            ),
                          ],
                        ),
                      ),

                      // Row 3: 4, 5, 6, -
                      Expanded(
                        child: Row(
                          children: [
                            _buildButton(
                                text: '4',
                                onPressed: () => _onNumberPressed('4')),
                            _buildButton(
                                text: '5',
                                onPressed: () => _onNumberPressed('5')),
                            _buildButton(
                                text: '6',
                                onPressed: () => _onNumberPressed('6')),
                            _buildButton(
                              text: '-',
                              onPressed: () => _onOperatorPressed('-'),
                              backgroundColor: const Color(0xFF8D7BFF),
                              textColor: Colors.white,
                            ),
                          ],
                        ),
                      ),

                      // Row 4: 1, 2, 3, +
                      Expanded(
                        child: Row(
                          children: [
                            _buildButton(
                                text: '1',
                                onPressed: () => _onNumberPressed('1')),
                            _buildButton(
                                text: '2',
                                onPressed: () => _onNumberPressed('2')),
                            _buildButton(
                                text: '3',
                                onPressed: () => _onNumberPressed('3')),
                            _buildButton(
                              text: '+',
                              onPressed: () => _onOperatorPressed('+'),
                              backgroundColor: const Color(0xFF8D7BFF),
                              textColor: Colors.white,
                            ),
                          ],
                        ),
                      ),

                      // Row 5: 0, ., =
                      Expanded(
                        child: Row(
                          children: [
                            _buildButton(
                              text: '0',
                              onPressed: () => _onNumberPressed('0'),
                              isWide: true,
                            ),
                            _buildButton(
                                text: '.', onPressed: _onDecimalPressed),
                            _buildButton(
                              text: '=',
                              onPressed: _onEqualsPressed,
                              backgroundColor: const Color(0xFF8D7BFF),
                              textColor: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ],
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
