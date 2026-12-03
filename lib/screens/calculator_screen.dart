import 'package:flutter/material.dart';

import '../Widget/button_widget.dart';
import '../controller/calculator_controller.dart';

class CalculatorScreen extends StatefulWidget {
  CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final CaculatorController _controller = CaculatorController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
                flex: 1,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          alignment: Alignment.centerLeft,
                          child: Text(_controller.question, style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),),
                        )
                      ),
                      Expanded(
                          child: Container(
                            alignment: Alignment.centerRight,
                            child: Text(_controller.answer, style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),),
                          )
                      )
                    ],
                  ),
                )),
            SizedBox(height: 20),
            Expanded(
              flex: 2,
              child: GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: _controller.buttons.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 5,
                  crossAxisSpacing: 5,
                ),
                itemBuilder: (context, index) {
                  final String button = _controller.buttons[index];
                  if (button == "C") {
                    return ButtonWidget(
                        text: button, bgColor: Colors.green,
                        onTap: () {
                          setState(() {
                            _controller.question = "0";
                            _controller.answer = "0";
                          });
                        },
                    );
                  } else if (button == "DEL") {
                    return ButtonWidget(
                        text: button, bgColor: Colors.red,
                        onTap: () {
                          setState(() {
                            _controller.question = _controller.question.substring(0, _controller.question.length - 1);
                            if(_controller.question.isEmpty) {
                              _controller.question = "0";
                            }
                          });
                        },
                    );
                  } else if (button == "=" || button == "ANS") {
                    return ButtonWidget(text: button, bgColor: Colors.orange,
                        onTap: () {
                          setState(() {
                            _controller.calculate();
                          });
                        },
                    );
                  }
                   return ButtonWidget(
                     text: button,
                     bgColor: Colors.blueAccent,
                     onTap: () {
                       setState(() {
                             if (_controller.question == "0") {
                               _controller.question = "";
                             }
                             _controller.question += button;
                           }

                       );
                     },
                   );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
