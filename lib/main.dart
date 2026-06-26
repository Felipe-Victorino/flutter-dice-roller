import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.red)),
      home: Scaffold(body: DiceRollerPage(), appBar: AppBar(title: Row( spacing: 12, children: [Icon(Icons.casino), Text("Dice Roller")],),)),
    );
  }
}

class DiceRollerPage extends StatefulWidget {
  const DiceRollerPage({super.key});

  @override
  State<StatefulWidget> createState() => DicePageState();
}

class DicePageState extends State<DiceRollerPage> {
  List<String> diceSizeNames = ['d2', 'd4', 'd6', 'd8', 'd10', 'd12', 'd20'];
  List<int> diceSizes = [2, 4, 6, 8, 10, 12, 20];
  int? _selectedDice;

  int? _total;
  final String defaultResults = "Results: ";
  String _resultString = "Results: ";

  Random rng = Random();

  TextEditingController n_ctrl = TextEditingController();

  void _clearResults() {
    setState(() {
      _resultString = defaultResults;
    });
  }

  void rollDice() {
    _clearResults();
    int total = rollNTimes();

    setState(() {
      _total = total;
    });
  }

  int rollNTimes() {
    int n = int.parse(n_ctrl.text);
    int rollTotal = 0;
    for (int i = 0; i < n; ++i) {
      int roll = rng.nextInt(diceSizes[_selectedDice!]) + 1;
      rollTotal += roll;
      _resultString = '$_resultString$roll + ';
    }

    if (_resultString != null && _resultString.isNotEmpty) {
      _resultString = _resultString.substring(0, _resultString.length - 2);
    }

    return rollTotal;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(24),
      child: Column(
        mainAxisAlignment: .start,
        crossAxisAlignment: .stretch,
        spacing: 24,

        children: [
          Column(
            mainAxisAlignment: .start,
            crossAxisAlignment: .stretch,
            spacing: 6,
            children: [
            Text("Amount of times to roll: "),
            TextField(
              controller: n_ctrl,
              keyboardType: .number,
              decoration: InputDecoration(border: OutlineInputBorder()),
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly,
              ],
            ),
          ],),

          Column(
            mainAxisAlignment: .start,
            crossAxisAlignment: .stretch,
            spacing: 6,
            children: <Widget>[
              Text("Dice sizes: "),
              Wrap(
                spacing: 6,
                runSpacing: 12,
                children: List<Widget>.generate(diceSizeNames.length, (
                  int index,
                ) {
                  return InputChip(
                    label: Text(diceSizeNames[index]),
                    selected: _selectedDice == index,
                    onSelected: (bool selected) {
                      setState(() {
                        if (_selectedDice == index) {
                          _selectedDice = null;
                        } else {
                          _selectedDice = index;
                        }
                      });
                    },
                  );
                }).toList(),
              ),
            ],
          ),

          ElevatedButton.icon(
            onPressed: rollDice,
            label: Text("Roll dice"),
            icon: Icon(Icons.casino_outlined),
          ),
          Divider(),
          Text("Total: $_total"),
          Text(_resultString),
        ],
      ),
    );
  }
}
