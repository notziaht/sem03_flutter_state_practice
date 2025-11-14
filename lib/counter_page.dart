import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sem03_provider/counter_buttons.dart';
import 'package:sem03_provider/counter_provider.dart';
import 'package:sem03_provider/counter_text.dart';

/*
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;

  void _increment() {
    // Los guines bajos indican la que no es p[ublico]
    _counter++;
    setState(() {});
  }

  void _decrement() {
    -_counter--;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Contador con setState')),
      body: Column(
        children: [
          CounterText(value: _counter),
          SizedBox(height: 10),
          Row(
            children: [
              CounterButtons(onIncrement: _increment, onDecrement: _decrement),
            ],
          ),
        ],
      ),
    );
  }
}
*/

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final value = context.watch<CounterProvider>().value;
    return Scaffold(
      appBar: AppBar(
        title: Text('Contador con provider'),
      ),
      body: Column(
        children: [
          CounterText(value: value),
          SizedBox(height: 16,),
          CounterButtons()
        ],
      ),
    );
  }
}
