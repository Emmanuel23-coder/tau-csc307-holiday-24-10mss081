import 'package:flutter/material.dart';

import '../utils/converter.dart';
import '../widgets/app_widgets.dart';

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

  static const _unitNames = {
    '°C': 'Celsius (°C)',
    '°F': 'Fahrenheit (°F)',
    'm': 'Metres (m)',
    'ft': 'Feet (ft)',
    'cm': 'Centimetres (cm)',
    'kg': 'Kilograms (kg)',
    'lb': 'Pounds (lb)',
  };

  String get _formula {
    if (_from == _to) return 'Same unit: no conversion needed';
    if (_from == '°C') return 'Formula: °F = (°C × 9/5) + 32';
    if (_from == '°F') return 'Formula: °C = (°F − 32) × 5/9';
    return 'Formula: 1 $_from = ${convert(1, _from, _to).toStringAsFixed(4)} $_to';
  }

  Widget _categoryCard(Category category, IconData icon, String label) {
    final selected = category == _category;
    final primary = Theme.of(context).colorScheme.primary;
    final color = selected ? primary : Colors.black54;

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          if (!selected) _changeCategory({category});
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: selected ? primary.withValues(alpha: 0.08) : Colors.white,
            border: Border.all(
              color: selected ? primary : const Color(0xFFE6E4F0),
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Icon(icon, color: color, size: 32),
              const SizedBox(height: 8),
              FittedBox(
                child: Text(label, style: TextStyle(color: color)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _unitPicker(String selected, ValueChanged<String> onChanged) {
    return InputDecorator(
      decoration: const InputDecoration(),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selected,
          isDense: true,
          isExpanded: true,
          items: [
            for (final unit in units[_category]!)
              DropdownMenuItem(value: unit, child: Text(_unitNames[unit]!)),
          ],
          onChanged: (unit) => setState(() => onChanged(unit!)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final primary = Theme.of(context).colorScheme.primary;

    return PageBody(
      children: [
        const Heading('Choose Category'),
        Row(
          children: [
            _categoryCard(
              Category.temperature,
              Icons.thermostat,
              'Temperature',
            ),
            const SizedBox(width: 10),
            _categoryCard(Category.length, Icons.straighten, 'Length'),
            const SizedBox(width: 10),
            _categoryCard(Category.weight, Icons.scale, 'Weight'),
          ],
        ),
        const SizedBox(height: 16),
        WhiteCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Heading('From'),
              _unitPicker(_from, (u) => _from = u),
              Align(
                child: IconButton(
                  tooltip: 'Swap units',
                  onPressed: _swapUnits,
                  icon: const Icon(Icons.swap_vert),
                ),
              ),
              const Heading('To'),
              _unitPicker(_to, (u) => _to = u),
              const SizedBox(height: 16),
              const Heading('Enter value'),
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
                decoration: const InputDecoration(hintText: 'e.g. 25'),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    const Text('Result'),
                    const SizedBox(height: 8),
                    Text(
                      _result,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: primary,
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(_formula, textAlign: TextAlign.center),
      ],
    );
  }
}
