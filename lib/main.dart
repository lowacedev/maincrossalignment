import 'package:flutter/material.dart';

void main() {
  runApp(const Task3Panal());
}

class Task3Panal extends StatelessWidget {
  const Task3Panal({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task 3 - Panal',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("TASK 3 - PANAL"),
          centerTitle: true,
          backgroundColor: Colors.teal,
        ),

  
        body: const ExampleMainAxisCenter(),
        // body: const ExampleMainAxisSpaceAround(),
        // body: const ExampleMainAxisSpaceBetween(),
        // body: const ExampleMainAxisSpaceEvenly(),
        // body: const ExampleMainAxisStart(),
        // body: const ExampleMainAxisEnd(),
        // body: const ExampleCrossAxisStart(),
        // body: const ExampleCrossAxisEnd(),
         // body: const ExampleCrossAxisCenter(),
        // body: const ExampleCrossAxisStretch(),
      ),
    );
  }
}

Widget buildExample(String title, Widget layout) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 20),
      layout,
    ],
  );
}

class ExampleMainAxisCenter extends StatelessWidget {
  const ExampleMainAxisCenter({super.key});
  @override
  Widget build(BuildContext context) {
    return buildExample(
      "MainAxisAlignment.center",
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: coloredBoxes(),
      ),
    );
  }
}

class ExampleMainAxisSpaceAround extends StatelessWidget {
  const ExampleMainAxisSpaceAround({super.key});
  @override
  Widget build(BuildContext context) {
    return buildExample(
      "MainAxisAlignment.spaceAround",
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: coloredBoxes(),
      ),
    );
  }
}

class ExampleMainAxisSpaceBetween extends StatelessWidget {
  const ExampleMainAxisSpaceBetween({super.key});
  @override
  Widget build(BuildContext context) {
    return buildExample(
      "MainAxisAlignment.spaceBetween",
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: coloredBoxes(),
      ),
    );
  }
}

class ExampleMainAxisSpaceEvenly extends StatelessWidget {
  const ExampleMainAxisSpaceEvenly({super.key});
  @override
  Widget build(BuildContext context) {
    return buildExample(
      "MainAxisAlignment.spaceEvenly",
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: coloredBoxes(),
      ),
    );
  }
}

class ExampleMainAxisStart extends StatelessWidget {
  const ExampleMainAxisStart({super.key});
  @override
  Widget build(BuildContext context) {
    return buildExample(
      "MainAxisAlignment.start",
      Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: coloredBoxes(),
      ),
    );
  }
}

class ExampleMainAxisEnd extends StatelessWidget {
  const ExampleMainAxisEnd({super.key});
  @override
  Widget build(BuildContext context) {
    return buildExample(
      "MainAxisAlignment.end",
      Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: coloredBoxes(),
      ),
    );
  }
}


class ExampleCrossAxisStart extends StatelessWidget {
  const ExampleCrossAxisStart({super.key});
  @override
  Widget build(BuildContext context) {
    return buildExample(
      "CrossAxisAlignment.start",
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: coloredBoxes(),
      ),
    );
  }
}

class ExampleCrossAxisEnd extends StatelessWidget {
  const ExampleCrossAxisEnd({super.key});
  @override
  Widget build(BuildContext context) {
    return buildExample(
      "CrossAxisAlignment.end",
      Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: coloredBoxes(),
      ),
    );
  }
}

class ExampleCrossAxisCenter extends StatelessWidget {
  const ExampleCrossAxisCenter({super.key});
  @override
  Widget build(BuildContext context) {
    return buildExample(
      "CrossAxisAlignment.center",
      Center( 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: coloredBoxes(),
        ),
      ),
    );
  }
}

class ExampleCrossAxisStretch extends StatelessWidget {
  const ExampleCrossAxisStretch({super.key});
  @override
  Widget build(BuildContext context) {
    return buildExample(
      "CrossAxisAlignment.stretch",
      SizedBox(
        height: 200,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: coloredBoxes(),
        ),
      ),
    );
  }
}


List<Widget> coloredBoxes() {
  return [
    Container(width: 70, height: 70, color: Colors.red),
    Container(width: 70, height: 70, color: Colors.yellow),
    Container(width: 70, height: 70, color: Colors.blue),
  ];
}
