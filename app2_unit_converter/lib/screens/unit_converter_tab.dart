import 'package:flutter/material.dart';

import '../utils/converter.dart';

class UnitConverterTab extends StatefulWidget {
  const UnitConverterTab({super.key});

  @override
  State<UnitConverterTab> createState() => _UnitConverterTabState();
}

// The "keep alive" mixin stops the input being lost when you switch tabs.
class _UnitConverterTabState extends State<UnitConverterTab>
    with AutomaticKeepAliveClientMixin {
  final _controller = TextEditingController();
  Category _category = Category.temperature;
  String _from = '°C';
  String _to = '°F';

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _changeCategory(Set<Category> selection) {
    setState(() {
      _category = selection.first;
      _from = units[_category]![0];
      _to = units[_category]![1];
      _controller.clear();
    });
  }

  String? _validate(String? text) {
    if (text == null || text.trim().isEmpty) return 'Enter a value';
    final number = double.tryParse(text.trim());
    if (number == null || !number.isFinite) return 'Enter a valid number';
    // Temperatures can be negative, but lengths and weights cannot.
    if (_category != Category.temperature && number < 0) {
      return 'Value cannot be negative';
    }
    return null;
  }

  String get _result {
    if (_validate(_controller.text) != null) return '—';
    final value = double.parse(_controller.text.trim());
    return '${convert(value, _from, _to).toStringAsFixed(2)} $_to';
  }

  Widget _unitPicker(
      String label,
      String selected,
      ValueChanged<String> onChanged,
      ) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selected,
          isDense: true,
          isExpanded: true,
          items: [
            for (final unit in units[_category]!)
              DropdownMenuItem(value: unit, child: Text(unit)),
          ],
          onChanged: (unit) => setState(() => onChanged(unit!)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SegmentedButton<Category>(
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(
                    value: Category.temperature,
                    label: Text('Temp'),
                  ),
                  ButtonSegment(value: Category.length, label: Text('Length')),
                  ButtonSegment(value: Category.weight, label: Text('Weight')),
                ],
                selected: {_category},
                onSelectionChanged: _changeCategory,
              ),
              const SizedBox(height: 20),
              TextFormField(
                // A new key for each category clears old error messages.
                key: ValueKey(_category),
                controller: _controller,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: _validate,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Value',
                  border: OutlineInputBorder(),
                ),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _unitPicker('From', _from, (u) => _from = u),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: _unitPicker('To', _to, (u) => _to = u)),
                ],
              ),
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      const Text('Result'),
                      const SizedBox(height: 8),
                      Text(
                        _result,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}