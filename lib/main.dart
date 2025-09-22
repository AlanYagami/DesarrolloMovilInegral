import 'package:desarrollo_movil_integral_alan/Student.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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
  String name = "Alan";
  int age = 21;
  bool programming = true;

  final List<String> students = ["Student1", "Student2", "Student3"];

  final Student student = Student("Alan Manuel Benitez García", "I20223tn046");

  final TextEditingController _txtNameCTRL = TextEditingController();
  final TextEditingController _txtIdCTRL = TextEditingController();

  List<Student> studentList = [];

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      if (_counter > 0) {
        _counter--;
      }
    });
  }

  Widget _getAllStudents() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Text("Student´s list: "),
        const SizedBox(height: 12),
        ...studentList
            .map((n) => Text("- ${n.name} (${n.studentId})"))
            .toList(),
      ],
    );
  }

  void _addStudent() {
    final name = _txtNameCTRL.text.trim();
    final studentId = _txtIdCTRL.text.trim();

    if (name.isEmpty || studentId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("El nombre y el ID no pueden estar vacíos")),
      );
      return;
    }
    setState(() {
      studentList.add(Student(name, studentId));
    });
    _txtNameCTRL.clear();
    _txtIdCTRL.clear();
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
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: TextField(
                controller: _txtNameCTRL,
                decoration: InputDecoration(
                  labelText: "Name:",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: TextField(
                controller: _txtIdCTRL,
                decoration: InputDecoration(
                  labelText: "Student Id:",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: ElevatedButton(
                onPressed: _addStudent,
                child: Text("Add Student"),
              ),
            ),
            SizedBox(height: 15),
            Text('Nombre $name'),
            Text('Edad $age'),
            Text('¿Soy bueno para la chamba?$programming'),
            SizedBox(height: 15),
            Text("Original Student: ${student.name}"),
            Text("Her Student Id is: ${student.studentId}"),
            _getAllStudents(),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: _decrementCounter,
            tooltip: 'Decrement',
            child: const Icon(Icons.remove),
          ),
          const SizedBox(width: 10),
          FloatingActionButton(
            onPressed: _incrementCounter,
            tooltip: 'Increment',
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
