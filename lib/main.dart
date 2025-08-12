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
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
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
  String _display = '0';
  String _previousValue = '';
  String _operation = '';
  bool _newNumber = true;
  bool _hasResult = false;

  void _onNumberPressed(String number) {
    setState(() {
      if (_newNumber || _hasResult) {
        _display = number;
        _newNumber = false;
        _hasResult = false;
      } else {
        if (_display == '0') {
          _display = number;
        } else {
          _display += number;
        }
      }
    });
  }

  void _onOperationPressed(String operation) {
    setState(() {
      if (_operation.isNotEmpty && !_newNumber) {
        _calculate();
      }
      _previousValue = _display;
      _operation = operation;
      _newNumber = true;
      _hasResult = false;
    });
  }

  void _calculate() {
    print('_calculate called: op=$_operation, prev=$_previousValue, display=$_display');
    
    // If no operation is set, just return (nothing to calculate)
    if (_operation.isEmpty) {
      print('No operation set, returning');
      return;
    }
    
    // If no previous value, use current display as previous value
    if (_previousValue.isEmpty) {
      print('No previous value, setting current as previous');
      _previousValue = _display;
      return;
    }

    double prev = double.parse(_previousValue);
    double current = double.parse(_display);
    double result = 0;

    print('Calculating: $prev $_operation $current');

    switch (_operation) {
      case '+':
        result = prev + current;
        break;
      case '-':
        result = prev - current;
        break;
      case '×':
        result = prev * current;
        break;
      case '÷':
        if (current != 0) {
          result = prev / current;
        } else {
          _display = 'Error';
          _newNumber = true;
          _hasResult = true;
          return;
        }
        break;
    }

    print('Result: $result');
    _display = result.toString();
    if (_display.endsWith('.0')) {
      _display = _display.substring(0, _display.length - 2);
    }
    _operation = '';
    _newNumber = true;
    _hasResult = true;
    
    print('Final display: $_display');
  }

  void _clear() {
    setState(() {
      _display = '0';
      _previousValue = '';
      _operation = '';
      _newNumber = true;
      _hasResult = false;
    });
  }

  void _delete() {
    setState(() {
      if (_display.length > 1) {
        _display = _display.substring(0, _display.length - 1);
      } else {
        _display = '0';
        _newNumber = true;
      }
    });
  }

  void _addDecimal() {
    setState(() {
      if (_newNumber) {
        _display = '0.';
        _newNumber = false;
        _hasResult = false;
      } else if (!_display.contains('.')) {
        _display += '.';
      }
    });
  }

  void _toggleSign() {
    setState(() {
      if (_display != '0') {
        if (_display.startsWith('-')) {
          _display = _display.substring(1);
        } else {
          _display = '-$_display';
        }
      }
    });
  }

  Widget _buildButton({
    required String text,
    required VoidCallback onPressed,
    Color? backgroundColor,
    Color? textColor,
    double? flex = 1,
  }) {
    return Expanded(
      flex: flex?.toInt() ?? 1,
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? Colors.grey[100],
            foregroundColor: textColor ?? Colors.black87,
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.all(20),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            // Display
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (_previousValue.isNotEmpty && _operation.isNotEmpty)
                      Text(
                        '$_previousValue $_operation',
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    // Debug info (you can remove this later)
                    if (_operation.isNotEmpty)
                      Text(
                        'Debug: Op=$_operation, Prev=$_previousValue, New=$_newNumber',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.red[400],
                        ),
                      ),
                    const SizedBox(height: 8),
                    Text(
                      _display,
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.w300,
                        color: Colors.grey[800],
                      ),
                      textAlign: TextAlign.end,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
            // Buttons
            Expanded(
              flex: 6,
              child: Container(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // First row: Clear, Delete, Toggle Sign, Division
                    Row(
                      children: [
                        _buildButton(
                          text: 'C',
                          onPressed: _clear,
                          backgroundColor: Colors.red[100],
                          textColor: Colors.red[800],
                        ),
                        _buildButton(
                          text: '⌫',
                          onPressed: _delete,
                          backgroundColor: Colors.orange[100],
                          textColor: Colors.orange[800],
                        ),
                        _buildButton(
                          text: '±',
                          onPressed: _toggleSign,
                          backgroundColor: Colors.orange[100],
                          textColor: Colors.orange[800],
                        ),
                        _buildButton(
                          text: '÷',
                          onPressed: () => _onOperationPressed('÷'),
                          backgroundColor: Colors.blue[100],
                          textColor: Colors.blue[800],
                        ),
                      ],
                    ),
                    // Second row: 7, 8, 9, Multiplication
                    Row(
                      children: [
                        _buildButton(
                          text: '7',
                          onPressed: () => _onNumberPressed('7'),
                        ),
                        _buildButton(
                          text: '8',
                          onPressed: () => _onNumberPressed('8'),
                        ),
                        _buildButton(
                          text: '9',
                          onPressed: () => _onNumberPressed('9'),
                        ),
                        _buildButton(
                          text: '×',
                          onPressed: () => _onOperationPressed('×'),
                          backgroundColor: Colors.blue[100],
                          textColor: Colors.blue[800],
                        ),
                      ],
                    ),
                    // Third row: 4, 5, 6, Subtraction
                    Row(
                      children: [
                        _buildButton(
                          text: '4',
                          onPressed: () => _onNumberPressed('4'),
                        ),
                        _buildButton(
                          text: '5',
                          onPressed: () => _onNumberPressed('5'),
                        ),
                        _buildButton(
                          text: '6',
                          onPressed: () => _onNumberPressed('6'),
                        ),
                        _buildButton(
                          text: '-',
                          onPressed: () => _onOperationPressed('-'),
                          backgroundColor: Colors.blue[100],
                          textColor: Colors.blue[800],
                        ),
                      ],
                    ),
                    // Fourth row: 1, 2, 3, Addition
                    Row(
                      children: [
                        _buildButton(
                          text: '1',
                          onPressed: () => _onNumberPressed('1'),
                        ),
                        _buildButton(
                          text: '2',
                          onPressed: () => _onNumberPressed('2'),
                        ),
                        _buildButton(
                          text: '3',
                          onPressed: () => _onNumberPressed('3'),
                        ),
                        _buildButton(
                          text: '+',
                          onPressed: () => _onOperationPressed('+'),
                          backgroundColor: Colors.blue[100],
                          textColor: Colors.blue[800],
                        ),
                      ],
                    ),
                    // Fifth row: 0, Decimal, Equal
                    Row(
                      children: [
                        _buildButton(
                          text: '0',
                          onPressed: () => _onNumberPressed('0'),
                          flex: 2,
                        ),
                        _buildButton(
                          text: '.',
                          onPressed: _addDecimal,
                        ),
                        _buildButton(
                          text: '=',
                          onPressed: () {
                            setState(() {
                              _calculate();
                            });
                          },
                          backgroundColor: Colors.green[100],
                          textColor: Colors.green[800],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
