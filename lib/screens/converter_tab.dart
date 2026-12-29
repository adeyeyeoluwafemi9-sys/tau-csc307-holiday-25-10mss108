import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../logic/unit_converter.dart';
import '../theme/app_theme.dart';
import '../widgets/instrument_panel.dart';
import '../widgets/page_body.dart';
import '../widgets/panel.dart';
import '../widgets/unit_picker.dart';

class ConverterTab extends StatefulWidget {
  const ConverterTab({super.key});

  @override
  State<ConverterTab> createState() => _ConverterTabState();
}

class _ConverterTabState extends State<ConverterTab>
    with AutomaticKeepAliveClientMixin {
  final _input = TextEditingController();
  UnitCategory _category = UnitCategory.temperature;
  Unit _from = Unit.celsius;
  Unit _to = Unit.fahrenheit;
  double _swapTurns = 0;

  // Keeps the typed value when the user visits the other tab.
  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _selectCategory(UnitCategory category) {
    setState(() {
      _category = category;
      _from = category.units[0];
      _to = category.units[1];
      _input.clear();
    });
  }

  
void _swap() {
  HapticFeedback.selectionClick();

  setState(() {
    final previousFrom = _from;
    _from = _to;
    _to = previousFrom;
  });
}


  Future<void> _copy(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(const SnackBar(content: Text('Result copied')));
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final theme = Theme.of(context);
    final result = convert(_input.text, _category, _from, _to);
    final value = result.value;
    final number = value == null ? '–' : formatNumber(value);

    return PageBody(
      children: [
        SegmentedButton<UnitCategory>(
          showSelectedIcon: false,
          expandedInsets: EdgeInsets.zero,
          segments: [
            for (final c in UnitCategory.values)
              ButtonSegment(value: c, label: Text(c.label)),
          ],
          selected: {_category},
          onSelectionChanged: (set) => _selectCategory(set.first),
        ),
        const SizedBox(height: 16),
        Panel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('From ${_from.label}', style: theme.textTheme.titleSmall),
              const SizedBox(height: 12),
              TextField(
                controller: _input,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                textInputAction: TextInputAction.done,
                style: theme.textTheme.headlineMedium
                    ?.copyWith(fontFeatures: AppTheme.tabular),
                decoration: InputDecoration(
                  hintText: '0',
                  suffixText: _from.symbol,
                  errorText: result.error,
                  suffixIcon: _input.text.isEmpty
                      ? null
                      : IconButton(
                          tooltip: 'Clear value',
                          icon: const Icon(Icons.close),
                          onPressed: () => setState(_input.clear),
                        ),
                ),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 12),
              UnitPicker(
                units: _category.units,
                selected: _from,
                onChanged: (u) => setState(() => _from = u),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Center(
          child: AnimatedRotation(
            turns: _swapTurns,
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            child: IconButton.filled(
              tooltip: 'Swap units',
              onPressed: _swap,
              icon: const Icon(Icons.swap_vert),
            ),
          ),
        ),
        const SizedBox(height: 8),
        InstrumentPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'To ${_to.label}',
                      style: const TextStyle(color: AppTheme.onInkMuted),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Copy result',
                    color: AppTheme.onInkMuted,
                    disabledColor: Colors.white24,
                    icon: const Icon(Icons.copy_outlined),
                    onPressed: value == null
                        ? null
                        : () => _copy('$number ${_to.symbol}'),
                  ),
                ],
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: FittedBox(
                  // A new key only when units change, not on every keystroke.
                  key: ValueKey((_from, _to)),
                  fit: BoxFit.scaleDown,
                  child: Text(
                    value == null ? number : '$number ${_to.symbol}',
                    key: const Key('result'),
                    style: const TextStyle(
                      color: AppTheme.amber,
                      fontSize: 52,
                      fontWeight: FontWeight.w700,
                      fontFeatures: AppTheme.tabular,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              UnitPicker(
                units: _category.units,
                selected: _to,
                onChanged: (u) => setState(() => _to = u),
              ),
            ],
          ),
        ),
        if (_category != UnitCategory.temperature) ...[
          const SizedBox(height: 12),
          Text(
            '1 ${_from.symbol} = '
            '${formatNumber(_to.fromBase(_from.toBase(1)))} ${_to.symbol}',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium
                ?.copyWith(fontFeatures: AppTheme.tabular),
          ),
        ],
      ],
    );
  }
}
