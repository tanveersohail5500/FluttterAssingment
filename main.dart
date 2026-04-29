import 'package:flutter/material.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TriangleAreaScreen(),
    );
  }
}

class TriangleAreaScreen extends StatefulWidget {
  const TriangleAreaScreen({super.key});

  @override
  State<TriangleAreaScreen> createState() => _TriangleAreaScreenState();
}

class _TriangleAreaScreenState extends State<TriangleAreaScreen> {
  final TextEditingController baseController = TextEditingController();
  final TextEditingController heightController = TextEditingController();

  double area = 0;

  void calculateArea() {
    double base = double.tryParse(baseController.text) ?? 0;
    double height = double.tryParse(heightController.text) ?? 0;

    setState(() {
      area = 0.5 * base * height;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Triangle Area Calculator", style: TextStyle(fontSize: 24),),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: baseController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter Base",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: heightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter Height",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: calculateArea,
              child: const Text("Calculate Area"),
            ),
            const SizedBox(height: 20),
            Text(
              "Area: $area",
              style: const TextStyle(fontSize: 22),
            ),
          ],
        ),
      ),
    );
  }
}

