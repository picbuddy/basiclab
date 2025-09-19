import 'package:flutter/material.dart';

void main() {
  runApp(Calc());
}

class Calc extends StatelessWidget {
  const Calc({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Calculator', home: CalcHome());
  }
}

class CalcHome extends StatefulWidget {
  const CalcHome({super.key});

  @override
  State<CalcHome> createState() => _CalcHomeState();
}

class _CalcHomeState extends State<CalcHome> {
  TextEditingController value1 = TextEditingController();
  TextEditingController value2 = TextEditingController();

  var sum = 'Result : ';
  int? selectOper = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Calculator')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(sum),
            SizedBox(height: 20,),
            TextField(
              controller: value1,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Enter number here', // Optional hint text
                border:
                    OutlineInputBorder(), // Optional border for a "box" appearance
              ),
            ),
            SizedBox(height: 20,),
            TextField(
              controller: value2,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Enter number here', // Optional hint text
                border:
                    OutlineInputBorder(), // Optional border for a "box" appearance
              ),
            ),
            RadioGroup<int>(
              groupValue: selectOper,
              onChanged: (int? value) => setState(() {
                selectOper = value;
              }),
              child: Row(
                children: <Widget>[
                  Expanded(child: RadioListTile<int>(title: Text('+'), value: 1)),
                  Expanded(child: RadioListTile<int>(title: Text('-'), value: 2)),
                  Expanded(child: RadioListTile<int>(title: Text('x'), value: 3)),
                  Expanded(child: RadioListTile<int>(title: Text('/'), value: 4)),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  var value1Int = double.parse(value1.value.text);
                  var value2Int = double.parse(value2.value.text);
                  var result = 0.0;
                  if (selectOper == 1) {
                    result = value1Int + value2Int;
                  } else if (selectOper == 2) {
                    result = value1Int - value2Int;
                  } else if (selectOper == 3) {
                    result = value1Int * value2Int;
                  } else {
                    result = value1Int / value2Int;
                  }
                  sum = 'Result : $result';
                });
              },
              child: Text('Calc~!!!!'),
            ),
          ],
        ),
      ),
    );
  }
}
