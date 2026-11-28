
import 'package:material_ui/material_ui.dart';
import 'home.dart';

void main() {
  runApp(const StudySprintApp());
}

class StudySprintApp extends StatelessWidget {
  const StudySprintApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'StudySprint',
      home: StudySprintHome(),
    );
  }
}
