import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mehngai_tracker/data/models/price_item.dart';

class SearchViewModel extends GetxController {
  final textCtrl = TextEditingController();
  final query = ''.obs;
  final recent = <String>['Chini', 'Pyaz', 'Petrol'].obs;

  /// Categories grid: (label, background, text colour)
  final categories = const <(String, Color, Color)>[
    ('Atta, Chawal', Color(0xFFFDEFD0), Color(0xFF6B3F00)),
    ('Doodh, Anda', Color(0xFFDDEFE6), Color(0xFF0A3D2E)),
    ('Ghee, Tel', Color(0xFFFBE6DA), Color(0xFF8A3A12)),
    ('Sabzi, Phal', Color(0xFFE8F1D8), Color(0xFF3E5A12)),
    ('Gosht, Murghi', Color(0xFFF3E1EA), Color(0xFF5E1F3F)),
    ('Petrol, Gas, Bijli', Color(0xFFE5EBF8), Color(0xFF1F3A7A)),
  ];

  /// TODO: yahan apna asli data lagayein (jahan se HomeViewModel items leta hai).
  /// Abhi demo data hai taake screen chal kar dikhe.
  List<PriceItem> get allItems => _demo;

  List<PriceItem> get results {
    final q = query.value.trim().toLowerCase();
    if (q.isEmpty) return const [];
    return allItems.where((i) => i.name.toLowerCase().contains(q)).toList();
  }

  void onChanged(String v) => query.value = v;

  void setQuery(String v) {
    textCtrl.text = v;
    textCtrl.selection = TextSelection.collapsed(offset: v.length);
    query.value = v;
  }

  void clear() {
    textCtrl.clear();
    query.value = '';
  }

  /// Keyboard se submit ya result tap par "pehle dhoondha" mein save.
  void remember(String v) {
    final t = v.trim();
    if (t.isEmpty) return;
    recent.removeWhere((e) => e.toLowerCase() == t.toLowerCase());
    recent.insert(0, t);
    if (recent.length > 5) recent.removeLast();
  }

  @override
  void onClose() {
    textCtrl.dispose();
    super.onClose();
  }
}

PriceItem _p(String id, String name, String badge, String tone, String unit,
        double price, double prev) =>
    PriceItem(
      id: id,
      name: name,
      badge: badge,
      tone: tone,
      category: 'demo',
      unit: unit,
      price: price,
      prevWeek: prev,
      yearAgo: prev,
    );

final _demo = <PriceItem>[
  _p('atta', 'Atta', 'At', 'sand', '20 kg thaila', 2687, 2695),
  _p('chini', 'Chini', 'Ch', 'blue', '1 kg', 145, 145.1),
  _p('pyaz', 'Pyaz', 'Py', 'lime', '1 kg', 193, 203),
  _p('anda', 'Anda (farm)', 'An', 'peach', '1 darjan', 253, 248.8),
  _p('daal_chana', 'Daal Chana', 'Da', 'sand', '1 kg', 271, 268.8),
  _p('daal_masoor', 'Daal Masoor, dhuli', 'Da', 'peach', '1 kg', 262, 260.7),
  _p('daal_moong', 'Daal Moong, dhuli', 'Da', 'lime', '1 kg', 356, 354.6),
  _p('petrol', 'Petrol (Super)', 'Pe', 'blue', 'litre', 393, 370),
];