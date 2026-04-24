import 'package:flutter/material.dart';

class CounterMod extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: CounterPage());
  }
}

class CounterPage extends StatefulWidget {
  @override
  _CounterPageState createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;

  void _decrement() {
    setState(() {
      _counter--;
    });
  }

  void _reset() {
    setState(() {
      _counter = 0;
    });
  }

  void _increment() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Flutter & setState()"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Counter", style: TextStyle(fontSize: 24)),
            SizedBox(height: 10),
            Text(
              '$_counter',
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _increment,
                  icon: Icon(Icons.add),
                  label: Text("Add"),
                ),
                SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: _decrement,
                  icon: Icon(Icons.remove),
                  label: Text("Minus"),
                ),
                SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: _reset,
                  icon: Icon(Icons.refresh),
                  label: Text("Reset"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
