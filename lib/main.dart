// lib/main.dart
import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(const NirantarEMIApp());

class NirantarEMIApp extends StatelessWidget {
  const NirantarEMIApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF0E7C66);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Nirantar EMI',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: seed,
        scaffoldBackgroundColor: const Color(0xFFF7F9F9),
        // ✅ no CardTheme.color (prevents your old error)
        cardColor: Colors.white,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 12,
          ),
        ),
      ),
      home: const HomeShell(),
    );
  }
}

/* -------------------------- Splash -------------------------- */
// class _Splash extends StatefulWidget {
//   const _Splash({super.key});
//   @override
//   State<_Splash> createState() => _SplashState();
// }

// class _SplashState extends State<_Splash> {
//   @override
//   void initState() {
//     super.initState();
//     Future.delayed(const Duration(seconds: 2), () {
//       if (!mounted) return;
//       Navigator.of(
//         context,
//       ).pushReplacement(MaterialPageRoute(builder: (_) => const HomeShell()));
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final cs = Theme.of(context).colorScheme;
//     return Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             SizedBox(
//               width: 120,
//               height: 120,
//               child: Image.asset(
//                 'assets/images/nirantar_emi_logo.jpg',
//                 fit: BoxFit.contain,
//                 errorBuilder: (_, __, ___) => Container(
//                   decoration: BoxDecoration(
//                     color: cs.primaryContainer,
//                     shape: BoxShape.circle,
//                   ),
//                   alignment: Alignment.center,
//                   child: Text(
//                     'NE',
//                     style: TextStyle(
//                       fontSize: 40,
//                       fontWeight: FontWeight.bold,
//                       color: cs.onPrimaryContainer,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 16),
//             Text(
//               'Nirantar EMI',
//               style: Theme.of(
//                 context,
//               ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
//             ),
//             const SizedBox(height: 24),
//             SizedBox(
//               width: 180,
//               child: LinearProgressIndicator(
//                 borderRadius: BorderRadius.circular(8),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

/* -------------------------- Shell -------------------------- */
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  final _pages = const [
    _EMIPage(),
    _ConvertPage(),
    _CalcPage(),
    _TodoPage(),
    _KarobarPage(),
  ];
  final _titles = const ['EMI', 'Convert', 'Calc', 'To-Do', 'Karobar'];
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Text(_titles[_index]),
        leading: GestureDetector(
          onTap: () => _scaffoldKey.currentState?.openDrawer(),
          child: Padding(
            padding: const EdgeInsets.only(left: 12),
            child: Image.asset(
              'assets/images/nirantar_emi_logo.png',
              errorBuilder: (_, __, ___) =>
                  Icon(Icons.account_balance_wallet, color: cs.primary),
            ),
          ),
        ),
      ),
      drawer: Drawer(
        child: Column(
          children: [
            // Drawer Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [cs.primary, cs.primaryContainer],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Image.asset(
                      'assets/images/nirantar_emi_logo.png',
                      width: 40,
                      height: 40,
                      errorBuilder: (_, __, ___) => Icon(
                        Icons.account_balance_wallet,
                        color: cs.primary,
                        size: 30,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Nirantar EMI',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: cs.onPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Your Financial Companion',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: cs.onPrimary.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),

            // Navigation Items
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildDrawerItem(
                    icon: Icons.payments,
                    title: 'EMI Calculator',
                    index: 0,
                    isSelected: _index == 0,
                  ),
                  _buildDrawerItem(
                    icon: Icons.swap_horiz,
                    title: 'Currency Converter',
                    index: 1,
                    isSelected: _index == 1,
                  ),
                  _buildDrawerItem(
                    icon: Icons.calculate,
                    title: 'Calculator',
                    index: 2,
                    isSelected: _index == 2,
                  ),
                  _buildDrawerItem(
                    icon: Icons.checklist,
                    title: 'To-Do List',
                    index: 3,
                    isSelected: _index == 3,
                  ),
                  _buildDrawerItem(
                    icon: Icons.receipt_long,
                    title: 'Karobar',
                    index: 4,
                    isSelected: _index == 4,
                  ),

                  const Divider(height: 32),

                  // Additional options
                  ListTile(
                    leading: Icon(Icons.settings, color: cs.outline),
                    title: const Text('Settings'),
                    onTap: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Settings coming soon!')),
                      );
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.help_outline, color: cs.outline),
                    title: const Text('Help & Support'),
                    onTap: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Help section coming soon!'),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            // Footer
            Container(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Version 1.0.0',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: cs.outline),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
      body: _pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.payments), label: 'EMI'),
          NavigationDestination(icon: Icon(Icons.swap_horiz), label: 'Convert'),
          NavigationDestination(icon: Icon(Icons.calculate), label: 'Calc'),
          NavigationDestination(icon: Icon(Icons.checklist), label: 'To-Do'),
          NavigationDestination(
            icon: Icon(Icons.receipt_long),
            label: 'Karobar',
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required int index,
    required bool isSelected,
  }) {
    final cs = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: isSelected
          ? BoxDecoration(
              color: cs.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            )
          : null,
      child: ListTile(
        leading: Icon(
          icon,
          color: isSelected ? cs.onPrimaryContainer : cs.outline,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isSelected ? cs.onPrimaryContainer : null,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
        onTap: () {
          setState(() => _index = index);
          Navigator.pop(context); // Close drawer
        },
      ),
    );
  }
}

/* -------------------------- 1) EMI -------------------------- */
class _EMIPage extends StatefulWidget {
  const _EMIPage();
  @override
  State<_EMIPage> createState() => _EMIPageState();
}

class _EMIPageState extends State<_EMIPage> {
  final _amount = TextEditingController();
  final _rate = TextEditingController();
  final _years = TextEditingController();
  final _months = TextEditingController();

  DateTime? _start;
  DateTime? _end;
  double? _emi;
  double? _totalInterest;
  double? _totalPayment;

  void _pickStart() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(now.year - 50),
      lastDate: DateTime(now.year + 50),
      initialDate: _start ?? now,
    );
    if (picked != null) setState(() => _start = picked);
  }

  void _calc() {
    final p = double.tryParse(_amount.text.trim()) ?? 0;
    final r = (double.tryParse(_rate.text.trim()) ?? 0) / 12 / 100;
    final n =
        (int.tryParse(_years.text.trim()) ?? 0) * 12 +
        (int.tryParse(_months.text.trim()) ?? 0);

    if (p <= 0 || n <= 0) {
      setState(() {
        _emi = null;
        _totalInterest = null;
        _totalPayment = null;
        _end = null;
      });
      return;
    }

    final emi = r == 0 ? p / n : p * r * pow(1 + r, n) / (pow(1 + r, n) - 1);
    final totalPayment = emi * n;
    final interest = totalPayment - p;

    DateTime? end;
    if (_start != null) {
      end = DateTime(_start!.year, _start!.month + n, _start!.day);
    }

    setState(() {
      _emi = emi;
      _totalPayment = totalPayment;
      _totalInterest = interest;
      _end = end;
    });
  }

  void _clear() {
    _amount.clear();
    _rate.clear();
    _years.clear();
    _months.clear();
    setState(() {
      _emi = null;
      _totalInterest = null;
      _totalPayment = null;
      _start = null;
      _end = null;
    });
  }

  @override
  void dispose() {
    _amount.dispose();
    _rate.dispose();
    _years.dispose();
    _months.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  readOnly: true,
                  decoration: const InputDecoration(
                    labelText: 'Start date',
                    hintText: '—',
                  ),
                  controller: TextEditingController(
                    text: _start == null ? '' : _fmtDate(_start!),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              FilledButton.tonal(
                onPressed: _pickStart,
                child: const Text('Pick'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _amount,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Loan amount (principal)',
            ),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _rate,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Annual interest rate (%)',
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _years,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Years'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextFormField(
                  controller: _months,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Months (0–11)'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: _calc,
                  icon: const Icon(Icons.calculate),
                  label: const Text('Calculate'),
                ),
              ),
              const SizedBox(width: 12),
              FilledButton.tonalIcon(
                onPressed: _clear,
                icon: const Icon(Icons.clear),
                label: const Text('Clear'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (_emi != null)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _kv('EMI / month', _money(_emi!)),
                    _kv('Total interest', _money(_totalInterest!)),
                    _kv('Total payment', _money(_totalPayment!)),
                    _kv('End date', _end == null ? '—' : _fmtDate(_end!)),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 60),
          Text(
            'Tip: set start date first for auto end date.',
            style: TextStyle(color: cs.outline),
          ),
        ],
      ),
    );
  }
}

/* --------------------- 2) Currency Converter --------------------- */
class _ConvertPage extends StatefulWidget {
  const _ConvertPage();
  @override
  State<_ConvertPage> createState() => _ConvertPageState();
}

class _ConvertPageState extends State<_ConvertPage> {
  final _amount = TextEditingController();
  final _manualRate = TextEditingController();
  bool _useManual = false;

  String _from = 'NPR';
  String _to = 'INR';
  double? _result;

  // Simple offline rates: value = NPR per 1 unit of code
  static const Map<String, double> _nprBase = {
    'NPR': 1.0,
    'INR': 1.6,
    'USD': 141.28,
    'AUD': 93.09,
    'AED': 38.47,
    'QAR': 38.81,
    'SAR': 37.66,
    'EUR': 165.11,
    'GBP': 190.44,
    'JPY': 0.96,
    'CNY': 19.78,
    'CAD': 102.21,
    'SGD': 110.12,
  };

  List<String> get _codes => _nprBase.keys.toList();

  static const _kRateStore = 'custom_rates_v1'; // key -> double
  Map<String, double> _customRates = {}; // pairKey: "FROM>TO" -> rate

  String get _pairKey => '$_from>$_to';

  @override
  void initState() {
    super.initState();
    _loadCustomRates();
  }

  Future<void> _loadCustomRates() async {
    final sp = await SharedPreferences.getInstance();
    final raw = sp.getString(_kRateStore);
    if (raw == null) return;
    final map = (jsonDecode(raw) as Map).map(
      (k, v) => MapEntry(k.toString(), (v as num).toDouble()),
    );
    setState(() => _customRates = map);
  }

  Future<void> _saveCustomRates() async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_kRateStore, jsonEncode(_customRates));
  }

  void _convert() {
    final amt = double.tryParse(_amount.text.trim()) ?? 0;
    if (amt <= 0) return setState(() => _result = null);

    double rate;
    if (_useManual) {
      final r = double.tryParse(_manualRate.text.trim()) ?? 0;
      if (r <= 0) return setState(() => _result = null);
      rate = r;
      // store for this pair
      _customRates[_pairKey] = r;
      _saveCustomRates();
    } else {
      // via NPR base
      final inNpr = amt * _nprBase[_from]!;
      final toAmt = inNpr / _nprBase[_to]!;
      setState(() => _result = toAmt);
      return;
    }

    // manual: 1 FROM = rate TO
    setState(() => _result = amt * rate);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    // preload manual field if we have a custom rate for current pair
    final pre = _customRates[_pairKey];
    if (pre != null && _manualRate.text.isEmpty) {
      _manualRate.text = pre.toString();
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: _from,
                  items: _codes
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) => setState(() {
                    _from = v!;
                  }),
                  decoration: const InputDecoration(labelText: 'From'),
                ),
              ),
              const SizedBox(width: 12),
              IconButton(
                tooltip: 'Swap',
                onPressed: () => setState(() {
                  final t = _from;
                  _from = _to;
                  _to = t;
                }),
                icon: const Icon(Icons.swap_horiz),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: _to,
                  items: _codes
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) => setState(() {
                    _to = v!;
                  }),
                  decoration: const InputDecoration(labelText: 'To'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _amount,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Amount'),
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('Use manual rate'),
            value: _useManual,
            onChanged: (v) => setState(() => _useManual = v),
          ),
          if (_useManual) ...[
            Row(
              children: [
                Expanded(
                  child: Text(
                    '1 $_from =',
                    textAlign: TextAlign.right,
                    style: TextStyle(color: cs.outline),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 140,
                  child: TextField(
                    controller: _manualRate,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Rate'),
                  ),
                ),
                const SizedBox(width: 8),
                Text(_to, style: TextStyle(color: cs.outline)),
              ],
            ),
            const SizedBox(height: 8),
          ],
          FilledButton.icon(
            onPressed: _convert,
            icon: const Icon(Icons.currency_exchange),
            label: const Text('Convert'),
          ),
          const SizedBox(height: 20),
          if (_result != null)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: _kv('Result', '${_result!.toStringAsFixed(2)} $_to'),
              ),
            ),
          const SizedBox(height: 60),
          Text(
            _useManual
                ? 'Manual rates are saved per pair and reused next time.'
                : 'Offline example rates (NPR base).',
            style: TextStyle(color: cs.outline),
          ),
        ],
      ),
    );
  }
}

/* -------------------------- 3) Calc -------------------------- */
class _CalcPage extends StatefulWidget {
  const _CalcPage();
  @override
  State<_CalcPage> createState() => _CalcPageState();
}

class _CalcPageState extends State<_CalcPage> {
  String _display = '0';
  String _op = '';
  double _acc = 0;
  bool _fresh = true;

  void _press(String key) {
    setState(() {
      if ('0123456789.'.contains(key)) {
        if (_fresh) {
          _display = key == '.' ? '0.' : key;
          _fresh = false;
        } else {
          if (key == '.' && _display.contains('.')) return;
          _display += key;
        }
      } else if ('+-×÷'.contains(key)) {
        _apply();
        _op = key;
        _fresh = true;
      } else if (key == '%') {
        final v = double.tryParse(_display) ?? 0;
        _display = (v / 100).toString();
      } else if (key == 'C') {
        _display = '0';
        _acc = 0;
        _op = '';
        _fresh = true;
      } else if (key == '=') {
        _apply();
        _op = '';
        _fresh = true;
      } else if (key == '+/-') {
        final v = double.tryParse(_display) ?? 0;
        _display = (-v).toString();
      }
    });
  }

  void _apply() {
    final v = double.tryParse(_display) ?? 0;
    if (_op.isEmpty) {
      _acc = v;
    } else {
      switch (_op) {
        case '+':
          _acc += v;
          break;
        case '-':
          _acc -= v;
          break;
        case '×':
          _acc *= v;
          break;
        case '÷':
          _acc = v == 0 ? 0 : _acc / v;
          break;
      }
    }
    _display = _acc.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Align(
            alignment: Alignment.centerRight,
            child: Text(
              _display,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: GridView.count(
            padding: const EdgeInsets.all(12),
            crossAxisCount: 4,
            childAspectRatio: 1.2,
            children: [
              _calcBtn('C'),
              _calcBtn('('),
              _calcBtn(')'),
              _calcBtn('%'),
              _calcBtn('7'),
              _calcBtn('8'),
              _calcBtn('9'),
              _calcBtn('÷'),
              _calcBtn('4'),
              _calcBtn('5'),
              _calcBtn('6'),
              _calcBtn('×'),
              _calcBtn('1'),
              _calcBtn('2'),
              _calcBtn('3'),
              _calcBtn('-'),
              _calcBtn('+/-'),
              _calcBtn('0'),
              _calcBtn('.'),
              _calcBtn('+'),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
          child: SizedBox(
            width: double.infinity,
            height: 56,
            child: FilledButton(
              onPressed: () => _press('='), // label only "="
              child: const Text('=', style: TextStyle(fontSize: 22)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _calcBtn(String label) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: FilledButton.tonal(
        onPressed: () => _press(label),
        child: Text(label, style: const TextStyle(fontSize: 18)),
      ),
    );
  }
}

/* -------------------------- 4) To-Do (with persistence) -------------------------- */
class _TodoPage extends StatefulWidget {
  const _TodoPage();
  @override
  State<_TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<_TodoPage> {
  final _controller = TextEditingController();
  final List<_Task> _items = [];
  static const _storeKey = 'todo_tasks_v1';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final sp = await SharedPreferences.getInstance();
    final raw = sp.getString(_storeKey);
    if (raw == null) return;
    final list = (jsonDecode(raw) as List)
        .map((e) => _Task.fromJson(e as Map<String, dynamic>))
        .toList();
    if (!mounted) return;
    setState(() {
      _items
        ..clear()
        ..addAll(list);
    });
  }

  Future<void> _save() async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(
      _storeKey,
      jsonEncode(_items.map((e) => e.toJson()).toList()),
    );
  }

  void _add() {
    final t = _controller.text.trim();
    if (t.isEmpty) return;
    setState(() {
      _items.add(_Task(title: t));
      _controller.clear();
    });
    _save();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: const InputDecoration(labelText: 'Enter task'),
                  onSubmitted: (_) => _add(),
                ),
              ),
              const SizedBox(width: 12),
              FilledButton(onPressed: _add, child: const Text('Add')),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            itemCount: _items.length,
            itemBuilder: (_, i) {
              final it = _items[i];
              return Card(
                child: CheckboxListTile(
                  title: Text(
                    it.title,
                    style: TextStyle(
                      decoration: it.done
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  value: it.done,
                  onChanged: (v) {
                    setState(() => it.done = v ?? false);
                    _save();
                  },
                  secondary: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () {
                      setState(() => _items.removeAt(i));
                      _save();
                    },
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _Task {
  _Task({required this.title, this.done = false});
  final String title;
  bool done;

  Map<String, dynamic> toJson() => {'title': title, 'done': done};
  factory _Task.fromJson(Map<String, dynamic> json) =>
      _Task(title: json['title'] as String, done: json['done'] as bool);
}

/* -------------------------- 5) Karobar (with persistence) -------------------------- */
class _KarobarPage extends StatefulWidget {
  const _KarobarPage();
  @override
  State<_KarobarPage> createState() => _KarobarPageState();
}

class _KarobarPageState extends State<_KarobarPage> {
  bool _isIncome = true;
  String _method = 'Cash';
  final _amount = TextEditingController();
  final _note = TextEditingController();

  // customer
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _photoUrl = TextEditingController();

  final List<_Txn> _txns = [];
  static const _storeKey = 'karobar_txns_v2';

  @override
  void initState() {
    super.initState();
    _load();
  }

  double get _income =>
      _txns.where((e) => e.isIncome).fold(0.0, (p, e) => p + e.amount);
  double get _expense =>
      _txns.where((e) => !e.isIncome).fold(0.0, (p, e) => p + e.amount);
  double get _balance => _income - _expense;

  Future<void> _load() async {
    final sp = await SharedPreferences.getInstance();
    final raw = sp.getString(_storeKey);
    if (raw == null) return;
    final list = (jsonDecode(raw) as List)
        .map((e) => _Txn.fromJson(e as Map<String, dynamic>))
        .toList();
    if (!mounted) return;
    setState(() {
      _txns
        ..clear()
        ..addAll(list);
    });
  }

  Future<void> _save() async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(
      _storeKey,
      jsonEncode(_txns.map((e) => e.toJson()).toList()),
    );
  }

  void _add() {
    final amt = double.tryParse(_amount.text.trim()) ?? 0;
    if (amt <= 0) return;

    // Require name & phone
    if (_name.text.trim().isEmpty || _phone.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Name and Phone are required')),
      );
      return;
    }

    setState(() {
      _txns.add(
        _Txn(
          isIncome: _isIncome,
          amount: amt,
          method: _method,
          note: _note.text.trim(),
          when: DateTime.now(),
          customer: _Customer(
            name: _name.text.trim(),
            phone: _phone.text.trim(),
            email: _email.text.trim(),
            photoUrl: _photoUrl.text.trim(),
          ),
        ),
      );
      _amount.clear();
      _note.clear();
    });
    _save();
  }

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    _name.dispose();
    _phone.dispose();
    _email.dispose();
    _photoUrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Summary (no overflow)
          Row(
            children: [
              Expanded(
                child: _summaryCard(
                  Icons.check_circle,
                  'Income',
                  _income,
                  Colors.green,
                ),
              ),
              Expanded(
                child: _summaryCard(
                  Icons.north_east,
                  'Expense',
                  _expense,
                  cs.error,
                ),
              ),
              Expanded(
                child: _summaryCard(
                  Icons.account_balance_wallet,
                  'Balance',
                  _balance,
                  _balance >= 0 ? Colors.green : cs.error,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: true, label: Text('Income')),
                  ButtonSegment(value: false, label: Text('Expense')),
                ],
                selected: {_isIncome},
                onSelectionChanged: (s) => setState(() => _isIncome = s.first),
              ),
              SizedBox(
                width: 220,
                child: DropdownButtonFormField<String>(
                  value: _method,
                  isExpanded: true,
                  items: const [
                    DropdownMenuItem(value: 'Cash', child: Text('Cash')),
                    DropdownMenuItem(value: 'Bank', child: Text('Bank')),
                    DropdownMenuItem(value: 'eSewa', child: Text('eSewa')),
                    DropdownMenuItem(value: 'Khalti', child: Text('Khalti')),
                    DropdownMenuItem(value: 'Card', child: Text('Card')),
                  ],
                  onChanged: (v) => setState(() => _method = v!),
                  decoration: const InputDecoration(labelText: 'Payment'),
                ),
              ),
              SizedBox(
                width: 180,
                child: TextField(
                  controller: _amount,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Amount'),
                ),
              ),
              SizedBox(
                width: 220,
                child: TextField(
                  controller: _note,
                  decoration: const InputDecoration(
                    labelText: 'Note (optional)',
                  ),
                ),
              ),
              SizedBox(
                width: 140,
                height: 48,
                child: FilledButton(onPressed: _add, child: const Text('Add')),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          ExpansionTile(
            title: const Text('Customer details'),
            initiallyExpanded: true,
            childrenPadding: const EdgeInsets.fromLTRB(8, 0, 8, 12),
            children: [
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  SizedBox(
                    width: 220,
                    child: TextField(
                      controller: _name,
                      decoration: const InputDecoration(labelText: 'Name *'),
                    ),
                  ),
                  SizedBox(
                    width: 220,
                    child: TextField(
                      controller: _phone,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(labelText: 'Phone *'),
                    ),
                  ),
                  SizedBox(
                    width: 220,
                    child: TextField(
                      controller: _email,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(labelText: 'Email'),
                    ),
                  ),
                  SizedBox(
                    width: 220,
                    child: TextField(
                      controller: _photoUrl,
                      decoration: const InputDecoration(
                        labelText: 'Photo URL (optional)',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (_txns.isEmpty)
            Padding(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: Text(
                  'No transactions',
                  style: TextStyle(color: cs.outline),
                ),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _txns.length,
              itemBuilder: (_, i) {
                final t = _txns[i];
                final sign = t.isIncome ? '+' : '-';
                final color = t.isIncome ? Colors.green : cs.error;
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: t.isIncome
                          ? cs.primaryContainer
                          : cs.errorContainer,
                      child: Icon(
                        t.isIncome ? Icons.arrow_back : Icons.north_east,
                        color: t.isIncome
                            ? cs.onPrimaryContainer
                            : cs.onErrorContainer,
                      ),
                    ),
                    title: Text(t.customer.name),
                    subtitle: Wrap(
                      spacing: 12,
                      children: [Text(t.method), Text(_fmtDate(t.when))],
                    ),
                    trailing: Text(
                      '$sign ${_money(t.amount)}',
                      style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _summaryCard(IconData icon, String label, double value, Color color) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: color.withOpacity(.15),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: TextStyle(color: cs.outline)),
                  const SizedBox(height: 2),
                  Text(
                    _money(value),
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* -------------------------- Models & helpers -------------------------- */
class _Customer {
  _Customer({
    required this.name,
    required this.phone,
    this.email = '',
    this.photoUrl = '',
  });

  final String name;
  final String phone;
  final String email;
  final String photoUrl;

  Map<String, dynamic> toJson() => {
    'name': name,
    'phone': phone,
    'email': email,
    'photoUrl': photoUrl,
  };

  factory _Customer.fromJson(Map<String, dynamic> json) => _Customer(
    name: json['name'] as String,
    phone: json['phone'] as String,
    email: (json['email'] ?? '') as String,
    photoUrl: (json['photoUrl'] ?? '') as String,
  );
}

class _Txn {
  _Txn({
    required this.isIncome,
    required this.amount,
    required this.method,
    required this.note,
    required this.when,
    required this.customer,
  });

  final bool isIncome;
  final double amount;
  final String method;
  final String note;
  final DateTime when;
  final _Customer customer;

  Map<String, dynamic> toJson() => {
    'isIncome': isIncome,
    'amount': amount,
    'method': method,
    'note': note,
    'when': when.toIso8601String(),
    'customer': customer.toJson(),
  };

  factory _Txn.fromJson(Map<String, dynamic> json) => _Txn(
    isIncome: json['isIncome'] as bool,
    amount: (json['amount'] as num).toDouble(),
    method: json['method'] as String,
    note: (json['note'] ?? '') as String,
    when: DateTime.parse(json['when'] as String),
    customer: _Customer.fromJson(json['customer'] as Map<String, dynamic>),
  );
}

Widget _kv(String k, String v) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      children: [
        Expanded(
          child: Text(k, style: const TextStyle(fontWeight: FontWeight.w600)),
        ),
        Text(v),
      ],
    ),
  );
}

String _fmtDate(DateTime d) =>
    '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

String _money(num v) {
  final s = v.abs().toStringAsFixed(2);
  return '₹ ${s.replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')}';
}
