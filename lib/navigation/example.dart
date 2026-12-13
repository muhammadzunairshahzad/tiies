import 'package:flutter/material.dart';

class Example extends StatefulWidget {
  const Example({super.key});

  @override
  State<Example> createState() => _ExampleState();
}

class _ExampleState extends State<Example> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          SizedBox(height: 70),
          Container(height: 30, color: Colors.red),
          Container(height: 30, color: Colors.black),
          Container(height: 30, color: Colors.blue),
          Row(
            children: [
              Container(height: 30, width: 80, color: Colors.red),
              Container(height: 30, width: 80, color: Colors.black),
              Container(height: 30, width: 80, color: Colors.blue),
            ],
          ),
          Container(height: 30, color: Colors.pink),
        ],
      ),
    );
  }
}
