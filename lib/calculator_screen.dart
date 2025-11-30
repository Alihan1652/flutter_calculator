import 'package:flutter/material.dart';
import 'package:flutter_calculator/calc_button_widget.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String result = '';
  int firstNumber = 0;
  int secondNumber = 0;
  bool isOperationClicked = false;
  String action = '';

  void selectOperation(String op) {
    action = op;
    firstNumber = int.tryParse(result) ?? 0;
    result = '';
    isOperationClicked = true;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFFEFF2F7),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [

              const SizedBox(height: 40),

              Text(
                result.isEmpty ? " " : result,
                style: const TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 40),

              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [

                        Row(
                          children: [
                            CalcButtonWidget(
                              text: 'C',
                              color: Colors.grey[350],
                              onTap: () => setState(() => result = ''),
                            ),
                            CalcButtonWidget(
                              text: '+/-',
                              color: Colors.grey[350],
                              onTap: () {},
                            ),
                            CalcButtonWidget(
                              text: '%',
                              color: Colors.grey[350],
                              onTap: () {},
                            ),
                          ],
                        ),

                        Row(
                          children: [
                            CalcButtonWidget(
                              text: '7',
                              onTap: () => setState(() => result += '7'),
                            ),
                            CalcButtonWidget(
                              text: '8',
                              onTap: () => setState(() => result += '8'),
                            ),
                            CalcButtonWidget(
                              text: '9',
                              onTap: () => setState(() => result += '9'),
                            ),
                          ],
                        ),

                        Row(
                          children: [
                            CalcButtonWidget(
                              text: '4',
                              onTap: () => setState(() => result += '4'),
                            ),
                            CalcButtonWidget(
                              text: '5',
                              onTap: () => setState(() => result += '5'),
                            ),
                            CalcButtonWidget(
                              text: '6',
                              onTap: () => setState(() => result += '6'),
                            ),
                          ],
                        ),

                        Row(
                          children: [
                            CalcButtonWidget(
                              text: '1',
                              onTap: () => setState(() => result += '1'),
                            ),
                            CalcButtonWidget(
                              text: '2',
                              onTap: () => setState(() => result += '2'),
                            ),
                            CalcButtonWidget(
                              text: '3',
                              onTap: () => setState(() => result += '3'),
                            ),
                          ],
                        ),

                        Row(
                          children: [
                            CalcButtonWidget(
                              text: '0',
                              width: 150,
                              onTap: () => setState(() => result += '0'),
                            ),
                            CalcButtonWidget(
                              text: '.',
                              onTap: () => setState(() => result += '.'),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const Spacer(),

                    Column(
                      children: [
                        CalcButtonWidget(
                          text: '÷',
                          color: Colors.orange,
                          textColor: Colors.white,
                          onTap: () => selectOperation('÷'),
                        ),
                        CalcButtonWidget(
                          text: '×',
                          color: Colors.orange,
                          textColor: Colors.white,
                          onTap: () => selectOperation('×'),
                        ),
                        CalcButtonWidget(
                          text: '-',
                          color: Colors.orange,
                          textColor: Colors.white,
                          onTap: () => selectOperation('-'),
                        ),
                        CalcButtonWidget(
                          text: '+',
                          color: Colors.orange,
                          textColor: Colors.white,
                          onTap: () => selectOperation('+'),
                        ),
                        CalcButtonWidget(
                          text: '=',
                          color: Colors.orange,
                          textColor: Colors.white,
                          onTap: () {
                            if (!isOperationClicked) return;

                            secondNumber = int.tryParse(result) ?? 0;

                            switch (action) {
                              case '+':
                                result = (firstNumber + secondNumber).toString();
                                break;

                              case '-':
                                result = (firstNumber - secondNumber).toString();
                                break;

                              case '×':
                                result = (firstNumber * secondNumber).toString();
                                break;

                              case '÷':
                                if (secondNumber == 0) {
                                  result = "";
                                } else {
                                  result = (firstNumber / secondNumber).toString();
                                }
                                break;
                            }

                            isOperationClicked = false;
                            setState(() {});
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
