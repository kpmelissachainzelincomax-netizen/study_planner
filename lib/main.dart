
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import 'database_helper.dart';

// TO StarT application.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // to connect and Configure SQLite for Chrome.
  if (kIsWeb) {
    databaseFactory = databaseFactoryFfiWeb;
  }

  await DatabaseHelper.instance.initDatabase();

  runApp(const MyStudyPlanner());
}

// The main application widget.
class MyStudyPlanner extends StatelessWidget {
  const MyStudyPlanner({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Study Planner',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF7F5FA),
        primarySwatch: Colors.deepPurple,
      ),
      home: const StudyPlannerScreen(),
    );
  }
}

//this is study planner screen.
class StudyPlannerScreen extends StatefulWidget {
  const StudyPlannerScreen({super.key});

  @override
  State<StudyPlannerScreen> createState() =>
      _StudyPlannerScreenState();
}

class _StudyPlannerScreenState extends State<StudyPlannerScreen> {
  final List<Map<String, dynamic>> goals = [];

  bool isLoading = true;

  // Load saved goals when the screen opens.
  @override
  void initState() {
    super.initState();
    loadGoals();
  }

  Future<void> loadGoals() async {
    final savedGoals =
        await DatabaseHelper.instance.getGoals();

    if (!mounted) return;

    setState(() {
      goals
        ..clear()
        ..addAll(savedGoals);
      isLoading = false;
    });
  }

  // To Calculate total study hours.
  int get totalHours {
    return goals.fold<int>(
      0,
      (sum, goal) => sum + (goal['hours'] as int),
    );
  }

  //Completed goals.
  int get completedGoals {
    return goals.where((goal) => goal['done'] == true).length;
  }

  //Count remaining goals.
  int get remainingGoals {
    return goals.where((goal) => goal['done'] == false).length;
  }

  //Change completion status and update database.
  Future<void> toggleGoal(int index) async {
    final goal = goals[index];
    final newStatus = !(goal['done'] as bool);

    await DatabaseHelper.instance.updateGoal(
      goal['id'] as int,
      newStatus,
    );

    if (!mounted) return;

    setState(() {
      goals[index]['done'] = newStatus;
    });
  }

  // Delete a goal from database and list.
  Future<void> deleteGoal(int index) async {
    final id = goals[index]['id'] as int;

    await DatabaseHelper.instance.deleteGoal(id);

    if (!mounted) return;

    setState(() {
      goals.removeAt(index);
    });
  }

  // Open the second screen and receive a new goal.
  Future<void> openAddGoalScreen() async {
    final newGoal = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddGoalScreen(),
      ),
    );

    if (newGoal == null) return;

    // Save the returned goal in SQLite.
    final newId =
        await DatabaseHelper.instance.insertGoal(newGoal);

    if (!mounted) return;

    setState(() {
      goals.add({
        ...newGoal,
        'id': newId,
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Application title.
      appBar: AppBar(
        title: const Text('My Study Planner'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'My Daily Goals',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Keep track of the subjects you plan to study.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Display study statistics.
                  Row(
                    children: [
                      Expanded(
                        child: StatCard(
                          title: 'Total Hours',
                          value: '$totalHours',
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: StatCard(
                          title: 'Completed',
                          value: '$completedGoals',
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: StatCard(
                          title: 'Remaining',
                          value: '$remainingGoals',
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Display an empty-list message.
                  if (goals.isEmpty)
                    const Expanded(
                      child: Center(
                        child: Text(
                          'No study goals yet. Add a new goal!',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black54,
                          ),
                        ),
                      ),
                    )
                  else
                    // Display goals using ListView.builder.
                    Expanded(
                      child: ListView.builder(
                        itemCount: goals.length,
                        itemBuilder: (context, index) {
                          final goal = goals[index];
                          final bool isDone = goal['done'];

                          return Card(
                            color: isDone
                                ? const Color(0xFFE7E1EF)
                                : Colors.white,
                            elevation: 2,
                            margin: const EdgeInsets.only(
                              bottom: 12,
                            ),
                            child: ListTile(
                              // Checkbox updates a goal.
                              leading: Checkbox(
                                value: isDone,
                                activeColor: Colors.deepPurple,
                                onChanged: (value) {
                                  toggleGoal(index);
                                },
                              ),

                              title: Text(
                                goal['subject'],
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  decoration: isDone
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                ),
                              ),

                              subtitle: Text(
                                '${goal['hours']} hours of study',
                              ),

                              // Delete button removes a goal.
                              trailing: IconButton(
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: Colors.redAccent,
                                ),
                                onPressed: () {
                                  deleteGoal(index);
                                },
                              ),

                              onTap: () {
                                toggleGoal(index);
                              },
                            ),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),

      // Open the Add Goal screen.
      floatingActionButton: FloatingActionButton(
        onPressed: openAddGoalScreen,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// Reusable statistics card.
class StatCard extends StatelessWidget {
  final String title;
  final String value;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 6,
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

// Second screen for adding a study goal.
class AddGoalScreen extends StatefulWidget {
  const AddGoalScreen({super.key});

  @override
  State<AddGoalScreen> createState() => _AddGoalScreenState();
}

class _AddGoalScreenState extends State<AddGoalScreen> {
  final TextEditingController subjectController =
      TextEditingController();

  final TextEditingController hoursController =
      TextEditingController();

  // Validate the entered information.
  void saveGoal() {
    final subject = subjectController.text.trim();
    final hours = int.tryParse(hoursController.text.trim());

    if (subject.isEmpty || hours == null || hours <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Enter a subject and a number of hours greater than zero.',
          ),
        ),
      );
      return;
    }

    //  Return the goal to the main screen.
    Navigator.pop(context, {
      'subject': subject,
      'hours': hours,
      'done': false,
    });
  }

  @override
  void dispose() {
    subjectController.dispose();
    hoursController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Study Goal'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: subjectController,
              decoration: const InputDecoration(
                labelText: 'Subject name',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: hoursController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Study hours',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saveGoal,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(14),
                ),
                child: const Text('Save Goal'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}