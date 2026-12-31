import 'package:flutter/material.dart';

import '../models/course.dart';
import '../widgets/app_widgets.dart';

class CgpaTab extends StatefulWidget {
  const CgpaTab({super.key});

  @override
  State<CgpaTab> createState() => _CgpaTabState();
}

class _CgpaTabState extends State<CgpaTab> with AutomaticKeepAliveClientMixin {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _units = TextEditingController();
  final _score = TextEditingController();
  final List<Course> _courses = [];
  String? _picked; // grade tapped by the user

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _name.dispose();
    _units.dispose();
    _score.dispose();
    super.dispose();
  }

  void _addCourse() {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _courses.add(
        Course(
          name: _name.text.trim(),
          units: int.parse(_units.text.trim()),
          score: double.tryParse(_score.text.trim()),
          letter: _picked,
        ),
      );
      _picked = null;
    });
    _formKey.currentState!.reset();
    _name.clear();
    _units.clear();
    _score.clear();
  }

  String? _validateName(String? text) {
    if (text == null || text.trim().isEmpty) return 'Enter the course';
    return null;
  }

  String? _validateUnits(String? text) {
    final units = int.tryParse(text?.trim() ?? '');
    if (units == null || units < 1 || units > 10) return 'Enter 1 to 10';
    return null;
  }

  String? _validateScore(String? text) {
    // The score can be left empty when a grade box has been tapped.
    if (_picked != null && (text == null || text.trim().isEmpty)) return null;
    final score = double.tryParse(text?.trim() ?? '');
    if (score == null || !(score >= 0 && score <= 100)) {
      return 'Enter 0 to 100';
    }
    return null;
  }

  Widget _field(
    String label,
    String hint,
    TextEditingController controller,
    String? Function(String?) validator, {
    TextInputType? keyboard,
    ValueChanged<String>? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Heading(label),
        TextFormField(
          controller: controller,
          validator: validator,
          keyboardType: keyboard,
          onChanged: onChanged,
          decoration: InputDecoration(hintText: hint),
        ),
      ],
    );
  }

  Color _gradeColor(String grade) {
    if (grade == 'A' || grade == 'B') return Colors.green.shade700;
    if (grade == 'C') return Colors.amber.shade800;
    if (grade == 'D') return Colors.orange.shade800;
    return Colors.red.shade700;
  }

  /// The grade for the score being typed, or null if it is not valid yet.
  String? get _typedGrade {
    if (_score.text.trim().isEmpty || _validateScore(_score.text) != null) {
      return null;
    }
    final score = double.parse(_score.text.trim());
    return Course(name: '', units: 1, score: score).grade;
  }

  Widget _gradeBox(String grade) {
    final selected = grade == (_picked ?? _typedGrade);
    final color = _gradeColor(grade);

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() {
          _picked = grade;
          _score.clear();
        }),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          padding: const EdgeInsets.symmetric(vertical: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? color : color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            grade,
            style: TextStyle(
              color: selected ? Colors.white : color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _courseTile(int index) {
    final course = _courses[index];

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: WhiteCard(
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(course.name),
                  Text(
                    course.score == null
                        ? '${course.units} CU'
                        : '${course.units} CU  •  Score ${course.score}',
                    style: const TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            ),
            Text(
              course.grade,
              style: TextStyle(
                color: _gradeColor(course.grade),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 16),
            Text(course.point.toStringAsFixed(2)),
            IconButton(
              tooltip: 'Remove course',
              color: Colors.red,
              icon: const Icon(Icons.delete_outline),
              onPressed: () => setState(() => _courses.removeAt(index)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _total(String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(label, textAlign: TextAlign.center),
          Text(
            value,
            style: TextStyle(
              color: Theme.of(context).colorScheme.primary,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    const number = TextInputType.numberWithOptions(decimal: true);

    return PageBody(
      children: [
        const Heading('Add Course'),
        WhiteCard(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _field(
                  'Course title',
                  'e.g. Data Structures',
                  _name,
                  _validateName,
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _field(
                        'Credit unit',
                        'e.g. 3',
                        _units,
                        _validateUnits,
                        keyboard: number,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _field(
                        'Score',
                        '0 to 100',
                        _score,
                        _validateScore,
                        keyboard: number,
                        onChanged: (_) => setState(() => _picked = null),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Heading('Grade'),
                Row(
                  children: [
                    for (final g in ['A', 'B', 'C', 'D', 'E', 'F'])
                      _gradeBox(g),
                  ],
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: _addCourse,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('Add Course'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Heading('Course List'),
        if (_courses.isEmpty) const WhiteCard(child: Text('No courses yet')),
        for (var i = 0; i < _courses.length; i++) _courseTile(i),
        const SizedBox(height: 12),
        WhiteCard(
          child: Row(
            children: [
              _total('Total Credit Units', '${totalUnits(_courses)}'),
              _total('CGPA', calculateGpa(_courses).toStringAsFixed(2)),
            ],
          ),
        ),
      ],
    );
  }
}
