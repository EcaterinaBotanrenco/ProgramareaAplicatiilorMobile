import 'dart:math' as m;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const AngleApp());

class AngleApp extends StatelessWidget {
  const AngleApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Conversie unghiuri',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            shape: const StadiumBorder(),
          ),
        ),
      ),
      home: const AnglePage(),
    );
  }
}

class AnglePage extends StatefulWidget {
  const AnglePage({super.key});
  @override
  State<AnglePage> createState() => _AnglePageState();
}

class _AnglePageState extends State<AnglePage> {
  final c = TextEditingController();
  bool degToRad = true;
  String? result;

  String get _hint => degToRad ? 'ex: 180' : 'ex: 3.14159';
  String _fmt(double x) => (x.abs() < 1e6)
      ? x.toStringAsFixed(6).replaceFirst(RegExp(r'0+$'), '').replaceFirst(RegExp(r'\.$'), '')
      : x.toString();

  void _convert() {
    final v = double.tryParse(c.text.trim().replaceAll(',', '.'));
    if (v == null) {
      setState(() => result = 'Valoare invalidă');
      return;
    }
    final out = degToRad ? v * m.pi / 180 : v * 180 / m.pi;
    HapticFeedback.selectionClick();
    setState(() => result = _fmt(out));
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Varianta 4 • Conversie unghiuri')),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [cs.surfaceContainerHighest, cs.surface],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      TextField(
                        controller: c,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                        decoration: InputDecoration(
                          labelText: 'Valoare',
                          hintText: _hint,
                          prefixIcon: const Icon(Icons.straighten),
                          suffixIcon: IconButton(
                            tooltip: 'Șterge',
                            onPressed: () { c.clear(); setState(() => result = null); },
                            icon: const Icon(Icons.clear),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: cs.outlineVariant),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: SwitchListTile(
                          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
                          title: Text(degToRad ? 'Grade → Radiani' : 'Radiani → Grade'),
                          subtitle: Text(degToRad ? 'r = g × π / 180' : 'g = r × 180 / π'),
                          secondary: const Icon(Icons.swap_horiz),
                          value: degToRad,
                          onChanged: (v) => setState(() => degToRad = v),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: _convert,
                              icon: const Icon(Icons.calculate),
                              label: const Text('Convertește'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          OutlinedButton.icon(
                            onPressed: () { c.clear(); setState(() => result = null); },
                            icon: const Icon(Icons.refresh),
                            label: const Text('Reset'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Rezultat',
                          border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 180),
                                transitionBuilder: (w, a) => SizeTransition(sizeFactor: a, axisAlignment: -1, child: w),
                                child: SelectableText(
                                  result == null ? '—'
                                      : result == 'Valoare invalidă'
                                      ? 'Valoare invalidă'
                                      : result!,
                                  key: ValueKey(result),
                                  style: Theme.of(context).textTheme.headlineSmall,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            if (result != null && result != 'Valoare invalidă')
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: cs.primaryContainer,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(degToRad ? 'rad' : '°',
                                    style: TextStyle(color: cs.onPrimaryContainer, fontWeight: FontWeight.w600)),
                              ),
                            IconButton(
                              tooltip: 'Copiază',
                              onPressed: (result == null || result == 'Valoare invalidă')
                                  ? null
                                  : () {
                                Clipboard.setData(ClipboardData(
                                    text: degToRad ? '${result!} rad' : '${result!} °'));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Rezultatul a fost copiat')),
                                );
                              },
                              icon: const Icon(Icons.copy_all),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
