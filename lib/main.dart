import 'package:flutter/material.dart';

void main() {
  runApp(const MyStudyPlanner());
}

//This is Main application widget
class MyStudyPlanner extends StatelessWidget {
  const MyStudyPlanner({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Study Planner',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xFFF7F5FA),
      ),
      home: const StudyPlannerScreen(),
    );
  }
}

// and this is a Home screen
class StudyPlannerScreen extends StatelessWidget {
  const StudyPlannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App bar
      appBar: AppBar(
        title: const Text('MY STUDY PLANNER'),
        backgroundColor: const Color(0xFF51416F),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      // Main screen content
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'My Study Goals',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF403354),
              ),
            ),

            const SizedBox(height: 20),

            //  First study goal card
            Card(
              color: Colors.white,
              child: const ListTile(
                title: Text('CHEMISTRY'),
                subtitle: Text('3 hours'),
              ),
            ),

            // Second study goal card
            Card(
              color: Colors.white,
              child: const ListTile(
                title: Text('IKINYARWANDA'),
                subtitle: Text('2 hours'),
              ),
            ),

            // This is a Third study goal card
            Card(
              color: Colors.white,
              child: const ListTile(
                title: Text('DBMS'),
                subtitle: Text('4 hours'),
              ),
            ),
          ],
        ),
      ),

      // Floating action button for adding a course.
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF8272A5),
        foregroundColor: Colors.white,
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}
