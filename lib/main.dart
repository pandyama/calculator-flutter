import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:math_parser/math_parser.dart';

Color background = Color(0xff011627);
Color keys = Color(0xff2ec4b6);

Color expression = Color(0xfff6f7f8);
Color result = Color(0xff2ec4b6);

Color deleteKey = Color(0xffff3366);

void main() {
  runApp(CalculatorApp());
}

class CalculatorApp extends StatefulWidget {
  const CalculatorApp({super.key});

  @override
  State<CalculatorApp> createState() => MyApp();
}

class MyApp extends State<CalculatorApp> {
  var operations = ["AC", "%", "/", "*", "-", "+", ".", "()"];

  var formula = [];

  double firstNum = 0.0;
  double secondNum = 0.0;
  var input = "";
  var output = "";
  var operation = "";
  var hideInput = false;
  var outputSize = 3.0;

  onButtonClick(value) {
    // Display the parsed expression in human-readable form

    print(value);
    if (input == "" && operations.contains(value)) {
      input = "";
    }
    // input = value;
    if (value == "AC") {
      input = "";
      output = "";
      formula = [];
    } else if (value == "+" || value == "-" || value == "*" || value == "/") {
      formula.add(value);
      input += value;
    } else if (value == "=") {
      print("formula >> $formula");
      final expression = MathNodeExpression.fromString(formula.join());

      print(expression);
      print(expression.calc(MathVariableValues({})));

      output = expression.calc(MathVariableValues({})).toString();

      formula = [];
    } else {
      formula.add(value);

      input += value;

      print("formula >> $formula");
    }

    setState(() {
      // input = input;
    });
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        textTheme: GoogleFonts.almaraiTextTheme(
          Theme.of(context).textTheme, // Merges with the default text theme
        ),
      ),
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home: Scaffold(
        backgroundColor: background,
        body: Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(12),
                // decoration: BoxDecoration(
                //   border: Border.all(color: Colors.blueAccent),
                // ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      input,
                      style: TextStyle(fontSize: 56, color: expression),
                    ),
                    SizedBox(height: 20),
                    Text(output, style: TextStyle(fontSize: 36, color: result)),
                  ],
                ),
              ),
            ),
            Row(
              children: [
                button(text: "AC"),
                button(text: "()"),
                button(text: "%"),
                button(text: "/"),
              ],
            ),
            Row(
              children: [
                button(text: "7", buttonColor: keys),
                button(text: "8", buttonColor: keys),
                button(text: "9", buttonColor: keys),
                button(text: "*"),
              ],
            ),
            Row(
              children: [
                button(text: "4", buttonColor: keys),
                button(text: "5", buttonColor: keys),
                button(text: "6", buttonColor: keys),
                button(text: "-"),
              ],
            ),
            Row(
              children: [
                button(text: "1", buttonColor: keys),
                button(text: "2", buttonColor: keys),
                button(text: "3", buttonColor: keys),
                button(text: "+"),
              ],
            ),
            Row(
              children: [
                button(text: "0", buttonColor: keys),
                button(text: "."),
                button(text: "Del", buttonColor: deleteKey),
                button(text: "="),
              ],
            ),
            // Row(
            //   children: [
            //     Expanded(flex: 3, child: button(text: "0")),
            //     Expanded(flex: 1, child: button(text: "=")),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }

  Widget button({text, tColor = Colors.black, buttonColor}) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(5),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            // shape: CircleBorder(),
            backgroundColor: buttonColor,
            // shape: CircleBorder(),
            padding: const EdgeInsets.all(16),
          ),
          onPressed: () => onButtonClick(text),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 24,
              color: tColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
