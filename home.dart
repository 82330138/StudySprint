
import 'package:material_ui/material_ui.dart';

class StudySprintHome extends StatefulWidget {
  const StudySprintHome({super.key});

  @override
  State<StudySprintHome> createState() {
    return _StudySprintHomeState();
  }
}

class _StudySprintHomeState extends State<StudySprintHome> {

  // Student inputs
  String _courseName = '';
  String _availableMinutes = '';
  String _numberOfTopics = '';

  // Study preferences
  String _studyMethod = 'Read Notes';
  String _breakLength = 'Short';
  bool _includeBreak = true;

  // Study method options
  final List<String> _methods = [
    'Read Notes',
    'Practice Questions',
    'Flashcards',
  ];

  // Result shown on the screen
  String _result = 'Your study plan will appear here.';

  // Update the course name
  void updateCourseName(String text) {
    setState(() {
      _courseName = text;
      _result = 'Press Create Study Plan to update.';
    });
  }

  // Update available minutes
  void updateMinutes(String text) {
    setState(() {
      _availableMinutes = text;
      _result = 'Press Create Study Plan to update.';
    });
  }

  // Update number of topics
  void updateTopics(String text) {
    setState(() {
      _numberOfTopics = text;
      _result = 'Press Create Study Plan to update.';
    });
  }

  // Calculate the study plan
  void createStudyPlan() {
    int? minutes = int.tryParse(_availableMinutes.trim());
    int? topics = int.tryParse(_numberOfTopics.trim());

    String message;

    if (_courseName.trim().isEmpty) {
      message = 'Please enter a course name.';
    }
    else if (minutes == null ||
        topics == null ||
        minutes <= 0 ||
        topics <= 0) {
      message = 'Please enter valid positive numbers.';
    }
    else if (minutes < 15) {
      message = 'Please enter at least 15 minutes.';
    }
    else {
      int breakMinutes = 0;

      // Determine the break duration
      if (minutes >= 45 && _includeBreak) {
        if (_breakLength == 'Short') {
          breakMinutes = 5;
        } else {
          breakMinutes = 10;
        }
      }

      // Calculate study time
      int studyMinutes = minutes - breakMinutes;
      int minutesPerTopic = studyMinutes ~/ topics;
      int remainingMinutes = studyMinutes % topics;

      if (minutesPerTopic < 1) {
        message = 'Too many topics for the available time.';
      }
      else {
        // Select a study tip
        String tip = '';

        if (_studyMethod == 'Read Notes') {
          tip = 'Read your notes and highlight key ideas.';
        }
        else if (_studyMethod == 'Practice Questions') {
          tip = 'Solve questions and review your mistakes.';
        }
        else {
          tip = 'Quiz yourself using flashcards.';
        }

        // Prepare the final result
        message =
        'Course: ${_courseName.trim()}\n'
            'Method: $_studyMethod\n'
            'Study Time: $studyMinutes minutes\n'
            'Break Time: $breakMinutes minutes\n'
            'Time Per Topic: $minutesPerTopic minutes\n'
            'Extra Review Time: $remainingMinutes minutes\n\n'
            'Tip: $tip';
      }
    }

    setState(() {
      _result = message;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('StudySprint'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              const Text(
                'Plan Your Study Session',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),
              const Text('Enter your course, time, and topics.'),
              const SizedBox(height: 25),

              // Course name
              const Text('Course Name'),
              const SizedBox(height: 8),

              TextField(
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter course name',
                ),
                onChanged: (text) {
                  updateCourseName(text);
                },
              ),

              const SizedBox(height: 20),

              // Available minutes
              const Text('Available Minutes'),
              const SizedBox(height: 8),

              TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter minutes',
                ),
                onChanged: (text) {
                  updateMinutes(text);
                },
              ),

              const SizedBox(height: 20),

              // Number of topics
              const Text('Number of Topics'),
              const SizedBox(height: 8),

              TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter number of topics',
                ),
                onChanged: (text) {
                  updateTopics(text);
                },
              ),

              const SizedBox(height: 20),

              // Study method dropdown
              const Text('Study Method'),
              const SizedBox(height: 8),

              DropdownMenu<String>(
                initialSelection: _studyMethod,
                dropdownMenuEntries: _methods.map((method) {
                  return DropdownMenuEntry<String>(
                    value: method,
                    label: method,
                  );
                }).toList(),

                onSelected: (String? value) {
                  if (value != null) {
                    setState(() {
                      _studyMethod = value;
                      _result = 'Press Create Study Plan to update.';
                    });
                  }
                },
              ),

              const SizedBox(height: 20),

              // Break checkbox
              Row(
                children: [
                  Checkbox(
                    value: _includeBreak,
                    onChanged: (bool? value) {
                      setState(() {
                        _includeBreak = value ?? false;
                        _result = 'Press Create Study Plan to update.';
                      });
                    },
                  ),
                  const Expanded(
                    child: Text('Include a Break'),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Break duration radio buttons
              const Text('Break Length'),

              RadioGroup<String>(
                groupValue: _breakLength,
                onChanged: (String? value) {
                  if (value != null) {
                    setState(() {
                      _breakLength = value;
                      _result = 'Press Create Study Plan to update.';
                    });
                  }
                },
                child: const Row(
                  children: [
                    Radio<String>(value: 'Short'),
                    Text('5 min'),
                    Radio<String>(value: 'Long'),
                    Text('10 min'),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Create plan button
              ElevatedButton(
                onPressed: () {
                  createStudyPlan();
                },
                child: const Text('Create Study Plan'),
              ),

              const SizedBox(height: 20),

              // Display study plan
              Card(
                color: Colors.deepPurple.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    _result,
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
