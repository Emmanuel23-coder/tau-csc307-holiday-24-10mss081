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

  void _swapUnits() {
    setState(() {
      final oldFrom = _from;
      _from = _to;
      _to = oldFrom;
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
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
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

  Widget _resultPanel() {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF4B2FB8), Color(0xFF7C5CE6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Text('Result', style: TextStyle(color: colors.primaryContainer)),
          const SizedBox(height: 8),
          Text(
            _result,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 36,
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
                    icon: Icon(Icons.thermostat),
                    label: Text('Temp'),
                  ),
                  ButtonSegment(
                    value: Category.length,
                    icon: Icon(Icons.straighten),
                    label: Text('Length'),
                  ),
                  ButtonSegment(
                    value: Category.weight,
                    icon: Icon(Icons.scale),
                    label: Text('Weight'),
                  ),
                ],
                selected: {_category},
                onSelectionChanged: _changeCategory,
              ),
              const SizedBox(height: 16),
              _resultPanel(),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      TextFormField(
                        // A new key for each category clears old errors.
                        key: ValueKey(_category),
                        controller: _controller,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: _validate,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                        decoration: InputDecoration(
                          labelText: 'Enter value',
                          prefixIcon: const Icon(Icons.edit_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _unitPicker(
                              'From',
                              _from,
                                  (u) => _from = u,
                            ),
                          ),
                          IconButton(
                            tooltip: 'Swap units',
                            onPressed: _swapUnits,
                            icon: const Icon(Icons.swap_horiz),
                          ),
                          Expanded(
                            child: _unitPicker('To', _to, (u) => _to = u),
                          ),
                        ],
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