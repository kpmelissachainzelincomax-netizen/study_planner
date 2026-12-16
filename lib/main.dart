import 'package:flutter/material.dart';

void main() {
  runApp(const MyStudyPlanner());
}

// STATIC: Main application
class MyStudyPlanner extends StatelessWidget {
  const MyStudyPlanner({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Study Planner',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8F6FC),
      ),
      home: const StudyPlannerScreen(),
    );
  }
}

// STATIC: Study planner home screen
class StudyPlannerScreen extends StatelessWidget {
  const StudyPlannerScreen({super.key});

  // STATIC: Study goal card
  Widget studyCard({
    required String subject,
    required String hours,
    required Color color,
    required IconData icon,
  }) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFEAE5F3)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 23,
              backgroundColor: color.withOpacity(0.13),
              child: Icon(
                icon,
                color: color,
                size: 21,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    subject,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF30205C),
                    ),
                  ),
                  const SizedBox(height: 7),
                  Row(
                    children: [
                      const Icon(
                        Icons.access_time,
                        size: 15,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '$hours hours',
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // STATIC: Application app bar
      appBar: AppBar(
        backgroundColor: const Color(0xFF493080),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'My Study Planner',
          style: TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),

      // STATIC: Main content
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // STATIC: Welcome section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFFE9E1FA),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome Back!',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF352064),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Plan your study goals and achieve more.',
                    style: TextStyle(
                      fontSize: 15,
                      color: Color(0xFF59468A),
                    ),
                  ),
                  SizedBox(height: 15),
                  SizedBox(
                    width: 55,
                    child: Divider(
                      thickness: 3,
                      color: Color(0xFF7655B5),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // STATIC: Study goals heading
            const Text(
              'My Study Goals',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF30205C),
              ),
            ),

            const SizedBox(height: 18),

            // STATIC: Mathematics study card
            studyCard(
              subject: 'Mathematics',
              hours: '3',
              color: const Color(0xFF7955B5),
              icon: Icons.calculate_outlined,
            ),

            // STATIC: Programming study card
            studyCard(
              subject: 'Programming',
              hours: '2',
              color: const Color(0xFF568B70),
              icon: Icons.code,
            ),

            // STATIC: Database study card
            studyCard(
              subject: 'Database Systems',
              hours: '4',
              color: const Color(0xFFD58A58),
              icon: Icons.storage_outlined,
            ),

            const SizedBox(height: 12),

            // STATIC: Motivational message
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFE9E1FA),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                'Small steps make big progress!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF493080),
                ),
              ),
            ),

            const SizedBox(height: 65),
          ],
        ),
      ),

      // STATIC: Floating action button
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF67449F),
        foregroundColor: Colors.white,
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}