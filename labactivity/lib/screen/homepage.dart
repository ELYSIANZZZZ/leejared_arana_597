import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String title = 'Homepage';

  TextEditingController number1 = TextEditingController();
  TextEditingController number2 = TextEditingController();
  TextEditingController number3 = TextEditingController();
  double total = 0;

  @override
  void initState() {
    super.initState();
    title = "Calculator";
    number1.text = "0";
    number2.text = "0";
    number3.text = "0";
  }

  void handleAddition() {
    setState(() {
      total = double.parse(number1.text) + double.parse(number2.text) + double.parse(number3.text);
    });
  }

  void handleSubtraction() {
    setState(() {
      total = double.parse(number1.text) - double.parse(number2.text) -  double.parse(number3.text);
    });
  }

  void handleMultiplication() {
    setState(() {
      total = double.parse(number1.text) * double.parse(number2.text) *  double.parse(number3.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title, style: TextStyle(fontSize: 24)),
            SizedBox(height: 20),
            TextField(
              controller: number1,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Enter first number"),
            ),
            TextField(
              controller: number2,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Enter second number"),
            ),
            TextField(
              controller: number3,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Enter third number"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: handleAddition,
              child: Text("Add Numbers"),
            ),
            ElevatedButton(
              onPressed: handleSubtraction,
              child: Text("Subtract Numbers"),
            ),
            ElevatedButton(
              onPressed: handleMultiplication,
              child: Text("Multiply Numbers"),
            ),
            SizedBox(height: 20),
            Text('Total: $total', style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}

