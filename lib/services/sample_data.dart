import '../models/learning_material.dart';
import '../models/quiz_question.dart';

class SampleData {
  static List<LearningMaterial> get learningMaterials => [
    LearningMaterial(
      id: 1,
      title: 'Dart Variables and Data Types',
      content: '''
Dart Variables and Data Types

Dart is a statically typed language, but it also supports type inference.

Variable Declaration:
var name = 'John'; // Type inferred
String name = 'John'; // Explicit type
dynamic value = 'Hello'; // Dynamic type
final pi = 3.14; // Runtime constant
const gravity = 9.8; // Compile-time constant

Basic Data Types:
- int: Integer numbers
- double: Floating-point numbers
- String: Text data
- bool: Boolean values
- List: Ordered collections
- Map: Key-value pairs
''',
      category: 'syntax',
    ),

    LearningMaterial(
      id: 2,
      title: 'Flutter Widget Basics',
      content: '''
Flutter Widget Basics

Flutter uses widgets as the building blocks of UI.

Stateless Widget:
class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text('Hello World'),
    );
  }
}

Stateful Widget:
class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int counter = 0; // PERBAIKAN: ganti _counter menjadi counter

  void incrementCounter() {
    setState(() {
      counter++; // PERBAIKAN: ganti _counter menjadi counter
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Count: \$counter'), // PERBAIKAN: ganti _counter menjadi counter
        ElevatedButton(
          onPressed: incrementCounter, // PERBAIKAN: ganti _incrementCounter
          child: Text('Increment'),
        ),
      ],
    );
  }
}
''',
      category: 'flutter',
    ),

    LearningMaterial(
      id: 3,
      title: 'Dart Functions and Methods',
      content: '''
Dart Functions and Methods

Functions are first-class objects in Dart.

Basic Function:
int add(int a, int b) {
  return a + b;
}

// Arrow function
int multiply(int a, int b) => a * b;

// Optional parameters
void printMessage(String message, [String prefix = 'INFO']) {
  print('[\$prefix] \$message');
}

// Named parameters
void configure({String host = 'localhost', int port = 8080}) {
  print('Connecting to \$host:\$port');
}
''',
      category: 'dart',
    ),
  ];

  static List<QuizQuestion> get quizQuestions => [
    QuizQuestion(
      id: 1,
      question: 'What is the correct way to declare a constant in Dart?',
      options: [
        'const int value = 10;',
        'final int value = 10;',
        'var value = const 10;',
        'Both A and B are correct'
      ],
      correctAnswerIndex: 3,
      explanation: 'Both const and final can be used to declare constants in Dart. const is compile-time constant, while final is runtime constant.',
      category: 'dart',
    ),

    QuizQuestion(
      id: 2,
      question: 'Which widget is used for layout in Flutter?',
      options: [
        'Container',
        'Column',
        'Row',
        'All of the above'
      ],
      correctAnswerIndex: 3,
      explanation: 'Flutter provides multiple layout widgets including Container, Column, Row, Stack, etc. for building UI layouts.',
      category: 'flutter',
    ),
  ];
}