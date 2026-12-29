import 'package:flutter/material.dart';

class ToolsPage extends StatefulWidget {
  const ToolsPage({super.key});

  @override
  State<ToolsPage> createState() => _ToolsPageState();
}

class _ToolsPageState extends State<ToolsPage> {
  final _a = TextEditingController();
  final _b = TextEditingController();
  String _result = '-';

  void _calc(String op) {
    final x = double.tryParse(_a.text);
    final y = double.tryParse(_b.text);
    if (x == null || y == null) {
      setState(() => _result = 'Input tidak valid');
      return;
    }
    double r;
    switch (op) {
      case '+':
        r = x + y;
        break;
      case '-':
        r = x - y;
        break;
      case '×':
        r = x * y;
        break;
      case '÷':
        r = y == 0 ? double.nan : x / y;
        break;
      default:
        return;
    }
    setState(() => _result = r.isNaN ? '∞' : r.toStringAsFixed(2));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(title: const Text('Tools'), backgroundColor: Colors.black),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _field(_a, 'Angka A'),
            const SizedBox(height: 12),
            _field(_b, 'Angka B'),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: ['+', '-', '×', '÷']
                  .map((op) => FilledButton(
                        onPressed: () => _calc(op),
                        child: Text(op, style: const TextStyle(fontSize: 18)),
                      ))
                  .toList(),
            ),
            const SizedBox(height: 24),
            Text('Hasil: $_result',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _field(TextEditingController c, String label) {
    return TextField(
      controller: c,
      keyboardType: TextInputType.number,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
