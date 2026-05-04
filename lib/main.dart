import 'package:flutter/material.dart';
import 'package:tugas_1_ppb/screen/list_profile.dart';
import 'screen/detail_profile.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
      home: DetailProfile(nama: 'I Putu Bayu Gelgel Wiyantara', nim: '123456789', bio: 'Flutter Developer'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  int step = 33;
  String nama = "default";
  String nim = "default";

  void _incrementCounter() {
    setState(() {
      _counter += step;
    });
  }

  void _decrementCounter() {
    if (_counter < step) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Counter tidak bisa kurang dari 0'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    setState(() {
      _counter -= step;
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 200,
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Nama',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) => setState(() {
                      nama = value;
                    }),
                  ),
                  SizedBox(height: 16),
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'NIM',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) => setState(() {
                      nim = value;
                    }),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            const Text("Step 33"),
            Text(
              '$nama - $nim',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _incrementCounter,
                  child: const Text('Increment'),
                ),
                ElevatedButton(
                  onPressed: _decrementCounter,
                  child: const Text('Decrement'),
                ),
                ElevatedButton(
                  onPressed: _resetCounter,
                  child: const Text('Reset'),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DetailProfile(nama: nama, nim: nim, bio: 'Flutter Developer'),
                  ),
                );
              },
              child: const Text('Go to Detail Profile'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ListProfile(),
                  ),
                );
              },
              child: const Text('Go to List Profile'),
            ),
          ],
        ),
      ),
    );
  }
}
