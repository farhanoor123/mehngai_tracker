import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:mehngai_tracker/data/models/price_item.dart';
import 'package:mehngai_tracker/modules/home/home_view_model.dart';

const _ground = Color(0xFFF5F4EF);
const _green = Color(0xFF1B6B4F);
const _deep = Color(0xFF0F4A38);
const _ink = Color(0xFF1A1A1A);
const _muted = Color(0xFF6B7280);
const _border = Color(0xFFE5E2D9);
const _red = Color(0xFFC0392B);

List<PriceItem> _items() => Get.isRegistered<HomeViewModel>()
    ? Get.find<HomeViewModel>().allItems
    : const <PriceItem>[];

String _rs(num v) {
  final s = v.round().toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
    b.write(s[i]);
  }
  return 'Rs $b';
}

class _Shell extends StatelessWidget {
  const _Shell({required this.title, required this.subtitle, required this.child});
  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _ground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () => Get.back(),
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: _border),
                  ),
                  child: const Icon(Icons.arrow_back, color: _ink),
                ),
              ),
              const SizedBox(height: 20),
              Text(title,
                  style: const TextStyle(
                      fontSize: 30,
                      height: 1.1,
                      fontWeight: FontWeight.w800,
                      color: _deep)),
              const SizedBox(height: 8),
              Text(subtitle,
                  style: const TextStyle(fontSize: 15, height: 1.5, color: _muted)),
              const SizedBox(height: 20),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child, this.color = Colors.white});
  final Widget child;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: _border),
        ),
        child: child,
      );
}

InputDecoration _field(String hint) => InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: _border)),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: _border)),
    );

class _Row extends StatelessWidget {
  const _Row({required this.item});
  final PriceItem item;
  @override
  Widget build(BuildContext context) {
    final pct = item.weekChangePct;
    final up = pct > 0;
    final c = item.isUp ? _red : (item.isDown ? _green : _muted);
    return _Card(
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFFE6F2EC),
            child: Text(item.badge,
                style: const TextStyle(color: _deep, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.shortName,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: _ink)),
                Text(item.subtitle, style: const TextStyle(color: _muted)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(_rs(item.price),
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: _ink)),
              Text('${up ? '↑' : '↓'} ${pct.abs().toStringAsFixed(1)}%',
                  style: TextStyle(color: c, fontWeight: FontWeight.w700)),
            ],
          ),
        ],
      ),
    );
  }
}

// ======================= HAFTA =======================
class HaftaScreen extends StatefulWidget {
  const HaftaScreen({super.key});
  @override
  State<HaftaScreen> createState() => _HaftaScreenState();
}

class _HaftaScreenState extends State<HaftaScreen> {
  int tab = 0;

  @override
  Widget build(BuildContext context) {
    final all = _items();
    final risers = all.where((i) => i.isUp).toList()
      ..sort((a, b) => b.weekChangePct.compareTo(a.weekChangePct));
    final fallers = all.where((i) => i.isDown).toList()
      ..sort((a, b) => a.weekChangePct.compareTo(b.weekChangePct));
    final list = tab == 0 ? risers : fallers;

    return _Shell(
      title: 'Is hafte kya badla?',
      subtitle: 'Pichle hafte se muqabla',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            _Chip('Mehnge hue (${risers.length})', tab == 0, () => setState(() => tab = 0)),
            const SizedBox(width: 8),
            _Chip('Sasti hui (${fallers.length})', tab == 1, () => setState(() => tab = 1)),
          ]),
          const SizedBox(height: 16),
          if (list.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Center(child: Text('Is hafte koi tabdeeli nahi', style: TextStyle(color: _muted))),
            )
          else
            for (final i in list) _Row(item: i),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip(this.label, this.selected, this.onTap);
  final String label;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          height: 38,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? _green : Colors.white,
            borderRadius: BorderRadius.circular(999),
            border: selected ? null : Border.all(color: _border, width: 1.5),
          ),
          child: Text(label,
              style: TextStyle(
                  fontWeight: FontWeight.w600, color: selected ? Colors.white : _ink)),
        ),
      );
}

// ======================= PETROL =======================
class PetrolScreen extends StatefulWidget {
  const PetrolScreen({super.key});
  @override
  State<PetrolScreen> createState() => _PetrolScreenState();
}

class _PetrolScreenState extends State<PetrolScreen> {
  late final TextEditingController rate;
  final km = TextEditingController(text: '20');
  final mileage = TextEditingController(text: '40');
  final days = TextEditingController(text: '26');

  @override
  void initState() {
    super.initState();
    final p = _items().where((i) => i.id.toLowerCase().contains('petrol'));
    rate = TextEditingController(text: p.isNotEmpty ? p.first.price.round().toString() : '');
  }

  @override
  void dispose() {
    rate.dispose();
    km.dispose();
    mileage.dispose();
    days.dispose();
    super.dispose();
  }

  double _n(TextEditingController c) => double.tryParse(c.text.trim()) ?? 0;

  @override
  Widget build(BuildContext context) {
    final r = _n(rate), k = _n(km), m = _n(mileage), d = _n(days);
    final perDay = m == 0 ? 0 : k / m * r;
    final perMonth = perDay * d;
    return _Shell(
      title: 'Petrol ka kharcha',
      subtitle: 'Petrol ka rate (Rs / litre) likhein, baqi hisab khud ho jayega.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Petrol rate (Rs / litre)', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          TextField(controller: rate, keyboardType: TextInputType.number, decoration: _field('maslan 270'), onChanged: (_) => setState(() {})),
          const SizedBox(height: 14),
          const Text('Rozana kitne km', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          TextField(controller: km, keyboardType: TextInputType.number, decoration: _field('20'), onChanged: (_) => setState(() {})),
          const SizedBox(height: 14),
          const Text('Gaari/bike ka mileage (km per litre)', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          TextField(controller: mileage, keyboardType: TextInputType.number, decoration: _field('40'), onChanged: (_) => setState(() {})),
          const SizedBox(height: 14),
          const Text('Mahine mein kitne din', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          TextField(controller: days, keyboardType: TextInputType.number, decoration: _field('26'), onChanged: (_) => setState(() {})),
          const SizedBox(height: 20),
          _Card(
            color: _deep,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Mahana petrol kharcha', style: TextStyle(color: Colors.white70)),
                const SizedBox(height: 6),
                Text(_rs(perMonth),
                    style: const TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w800)),
                const SizedBox(height: 6),
                Text('Rozana ${_rs(perDay)}', style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ======================= BUDGET =======================
class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key});
  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  final budget = TextEditingController(text: '25000');
  final Map<String, int> qty = {};

  @override
  void dispose() {
    budget.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = _items();
    final b = double.tryParse(budget.text.trim()) ?? 0;
    double total = 0;
    for (final i in items) {
      total += (qty[i.id] ?? 0) * i.price;
    }
    final left = b - total;
    final ratio = b == 0 ? 0.0 : (total / b).clamp(0.0, 1.0);

    return _Shell(
      title: 'Mahana budget',
      subtitle: 'Budget likhein aur har cheez ki miqdar chunein, kharcha khud nikalega.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Mahana budget (Rs)', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          TextField(controller: budget, keyboardType: TextInputType.number, decoration: _field('25000'), onChanged: (_) => setState(() {})),
          const SizedBox(height: 16),
          _Card(
            color: _deep,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Kharcha: ${_rs(total)}',
                    style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: ratio,
                    minHeight: 10,
                    backgroundColor: Colors.white24,
                    color: left < 0 ? Colors.redAccent : Colors.lightGreenAccent,
                  ),
                ),
                const SizedBox(height: 8),
                Text(left >= 0 ? 'Bacha: ${_rs(left)}' : 'Budget se ${_rs(-left)} zyada',
                    style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          if (items.isEmpty)
            const Text('Rate abhi load nahi hue. Home par wapas ja kar dobara aayein.',
                style: TextStyle(color: _muted)),
          for (final i in items)
            _Card(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(i.shortName,
                            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                        Text('${i.subtitle} · ${_rs(i.price)}', style: const TextStyle(color: _muted)),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => setState(() {
                      final q = qty[i.id] ?? 0;
                      if (q > 0) qty[i.id] = q - 1;
                    }),
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                  Text('${qty[i.id] ?? 0}', style: const TextStyle(fontWeight: FontWeight.w700)),
                  IconButton(
                    onPressed: () => setState(() => qty[i.id] = (qty[i.id] ?? 0) + 1),
                    icon: const Icon(Icons.add_circle, color: _green),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ======================= VERIFY =======================
class VerifyScreen extends StatefulWidget {
  const VerifyScreen({super.key});
  @override
  State<VerifyScreen> createState() => _VerifyScreenState();
}

class _VerifyScreenState extends State<VerifyScreen> {
  final shopPrice = TextEditingController();
  PriceItem? selected;

  @override
  void dispose() {
    shopPrice.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = _items();
    selected ??= items.isNotEmpty ? items.first : null;
    final sp = double.tryParse(shopPrice.text.trim());
    final s = selected;

    Widget? result;
    if (s != null && sp != null && sp > 0) {
      final diff = sp - s.price;
      final pct = diff / s.price * 100;
      late String msg;
      late Color col;
      if (pct > 10) {
        msg = 'Dukaan ka rate zyada hai';
        col = _red;
      } else if (pct < -10) {
        msg = 'Dukaan ka rate kam hai, acha hai';
        col = _green;
      } else {
        msg = 'Rate theek hai (PBS ke qareeb)';
        col = _green;
      }
      result = _Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(msg, style: TextStyle(color: col, fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            Text('PBS rate: ${_rs(s.price)}'),
            Text('Dukaan ka rate: ${_rs(sp)}'),
            Text('Farq: ${diff >= 0 ? '+' : '-'}${_rs(diff.abs())} (${pct.toStringAsFixed(1)}%)',
                style: TextStyle(color: col, fontWeight: FontWeight.w700)),
          ],
        ),
      );
    }

    return _Shell(
      title: 'Rate verify karein',
      subtitle: 'Dukaan ka rate likhein aur PBS ke sarkari rate se muqabla karein.',
      child: items.isEmpty
          ? const Text('Rate abhi load nahi hue. Home par wapas ja kar dobara aayein.',
              style: TextStyle(color: _muted))
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Cheez chunein', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: _border),
                  ),
                  child: DropdownButton<PriceItem>(
                    value: s,
                    isExpanded: true,
                    underline: const SizedBox(),
                    items: [
                      for (final i in items)
                        DropdownMenuItem(value: i, child: Text('${i.shortName} (${i.unit})')),
                    ],
                    onChanged: (v) => setState(() => selected = v),
                  ),
                ),
                const SizedBox(height: 14),
                const Text('Dukaan ka rate (Rs)', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                TextField(
                  controller: shopPrice,
                  keyboardType: TextInputType.number,
                  decoration: _field('maslan 2800'),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 20),
                if (result != null) result,
              ],
            ),
    );
  }
}