import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'package:mehngai_tracker/app/theme/app_colors.dart';
import 'package:mehngai_tracker/app/theme/app_theme.dart';
import 'package:mehngai_tracker/core/utils/coming_soon.dart';
import 'package:mehngai_tracker/data/models/price_item.dart';

const _ink = Color(0xFF12201B);
const _muted = Color(0xFF5F6B65);
const _border = Color(0xFFE9E6DA);
const _green = Color(0xFF0B6B4F);
const _orange = Color(0xFFB8410A);
const _amber = Color(0xFFF4A62A);

TextStyle _t(double size,
        {Color color = _ink, FontWeight w = FontWeight.w400}) =>
    AppText.body(size: size, color: color).copyWith(fontWeight: w);

String _rs(num v) {
  final s = v.round().abs().toString();
  final c = s.replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',');
  return 'Rs $c';
}

const _tones = <String, (Color, Color)>{
  'mint': (Color(0xFFDDEFE6), Color(0xFF0A3D2E)),
  'sand': (Color(0xFFFDEFD0), Color(0xFF6B3F00)),
  'amber': (Color(0xFFFDEFD0), Color(0xFF6B3F00)),
  'peach': (Color(0xFFFBE6DA), Color(0xFF8A3A12)),
  'coral': (Color(0xFFFBE6DA), Color(0xFF8A3A12)),
  'lime': (Color(0xFFE8F1D8), Color(0xFF3E5A12)),
  'blue': (Color(0xFFE5EBF8), Color(0xFF1F3A7A)),
  'sky': (Color(0xFFE5EBF8), Color(0xFF1F3A7A)),
  'plum': (Color(0xFFF3E1EA), Color(0xFF5E1F3F)),
  'pink': (Color(0xFFF3E1EA), Color(0xFF5E1F3F)),
};

/// Rate add karein: cheez, dukaan, aaj ka rate, photo (optional).
class AddRateView extends StatefulWidget {
  const AddRateView({super.key, required this.item, this.allItems = const []});

  final PriceItem item;

  /// "Badlein" dabane par is list se doosri cheez chuni ja sakti hai.
  final List<PriceItem> allItems;

  @override
  State<AddRateView> createState() => _AddRateViewState();
}

class _AddRateViewState extends State<AddRateView> {
  late PriceItem _item = widget.item;
  late final TextEditingController _ctrl =
      TextEditingController(text: widget.item.price.round().toString());

  // TODO: asli dukanein location/API se aayen.
  final List<String> _shops = ['Al-Noor Store', 'Madina Mart'];
  late String _shop = _shops.first;

  double get _value => double.tryParse(_ctrl.text.trim()) ?? 0;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  // "20 kg thaila" -> "20 kg ka", "1 darjan, farm" -> "1 darjan ka"
  String get _perLabel =>
      '${_item.unit.split(',').first.split(' ').take(2).join(' ')} ka';

  Future<void> _pickItem() async {
    if (widget.allItems.isEmpty) {
      ComingSoon.show('Cheez badalna');
      return;
    }
    final picked = await showModalBottomSheet<PriceItem>(
      context: context,
      backgroundColor: AppColors.ground,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) =>
          _ItemPicker(items: widget.allItems, selectedId: _item.id),
    );
    if (picked != null) {
      setState(() {
        _item = picked;
        _ctrl.text = picked.price.round().toString();
      });
    }
  }

  Future<void> _addShop() async {
    final c = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.white,
        title: Text('Nayi dukaan', style: _t(18, w: FontWeight.w700)),
        content: TextField(
          controller: c,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(hintText: 'Dukaan ka naam'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Cancel',
                style: _t(15, color: _muted, w: FontWeight.w700)),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(c.text.trim()),
            child: Text('Shamil karein',
                style: _t(15, color: _green, w: FontWeight.w700)),
          ),
        ],
      ),
    );
    c.dispose();
    if (name != null && name.isNotEmpty) {
      setState(() {
        _shops.add(name);
        _shop = name;
      });
    }
  }

  Future<void> _submit() async {
    final v = _value;
    if (v <= 0) {
      Get.snackbar('Rate likhein', 'Pehle aaj ka rate daalein.',
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16));
      return;
    }

    // PBS se bohat door rate ho to pehle check karwayen.
    final pct = _item.price == 0 ? 0 : (v - _item.price) / _item.price * 100;
    if (pct.abs() >= 25) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (_) => AlertDialog(
          backgroundColor: Colors.white,
          icon: const Icon(Icons.warning_amber_rounded,
              color: _amber, size: 32),
          title: Text('Bohat ${pct < 0 ? 'kam' : 'zyada'} rate',
              style: _t(18, w: FontWeight.w700)),
          content: Text(
            '${_rs(v)} PBS average (${_rs(_item.price)}) se '
            '${pct.abs().toStringAsFixed(0)}% ${pct < 0 ? 'kam' : 'zyada'} hai. '
            'Kya yeh rate sahi hai?',
            style: _t(15, color: _muted),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text('Dobara dekhein',
                  style: _t(15, color: _muted, w: FontWeight.w700)),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text('Haan, sahi hai',
                  style: _t(15, color: _green, w: FontWeight.w700)),
            ),
          ],
        ),
      );
      if (ok != true) return;
    }

    // TODO: yahan repository se rate server/local par save karein.
    Get.back();
    Get.snackbar(
      'Shukriya!',
      '${_item.shortName} ka rate ${_rs(v)} jama ho gaya. '
          'Sahi nikla to +10 points milenge.',
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tone = _tones[_item.tone] ?? _tones['mint']!;

    return Scaffold(
      backgroundColor: AppColors.ground,
      body: SafeArea(
        bottom: false,
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () => FocusScope.of(context).unfocus(),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            children: [
              // Top bar
              Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Material(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: const BorderSide(color: _border),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: Get.back,
                        child: const SizedBox(
                          width: 48,
                          height: 48,
                          child: Icon(Icons.close_rounded, color: _ink),
                        ),
                      ),
                    ),
                  ),
                  Text('Rate add karein', style: _t(20, w: FontWeight.w700)),
                ],
              ),
              const SizedBox(height: 22),

              // 1. Cheez
              const _Label('1. CHEEZ'),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: _cardDeco(),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: tone.$1,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(_item.badge,
                          style: _t(16, color: tone.$2, w: FontWeight.w700)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_item.shortName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: _t(17, w: FontWeight.w700)),
                          Text(_item.subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: _t(13.5, color: _muted)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: _pickItem,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 11),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE6F2EC),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text('Badlein',
                            style: _t(14.5, color: _green, w: FontWeight.w700)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),

              // 2. Dukaan
              const _Label('2. DUKAAN'),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final s in _shops)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: _ShopChip(
                          label: s,
                          selected: s == _shop,
                          onTap: () => setState(() => _shop = s),
                        ),
                      ),
                    _ShopChip(
                      label: '+ Nayi dukaan',
                      selected: false,
                      onTap: _addShop,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text('Aap ki location se 300 m door',
                  style: _t(13.5, color: _muted)),
              const SizedBox(height: 22),

              // 3. Aaj ka rate
              const _Label('3. AAJ KA RATE'),
              const SizedBox(height: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: _green, width: 1.8),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text('Rs',
                        style: _t(22, color: _muted, w: FontWeight.w600)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _ctrl,
                        onChanged: (_) => setState(() {}),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(7),
                        ],
                        style: AppText.heading(size: 44, color: _ink),
                        decoration: const InputDecoration(
                          isDense: true,
                          border: InputBorder.none,
                          hintText: '0',
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(_perLabel,
                        style: _t(15, color: _muted, w: FontWeight.w600)),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              _DiffLine(item: _item, value: _value),
              const SizedBox(height: 22),

              // 4. Photo
              const _Label('4. TAG KI PHOTO (OPTIONAL)'),
              const SizedBox(height: 8),
              InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => ComingSoon.show('Photo lena'),
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFCFCBBE)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.photo_camera_outlined,
                          color: _green, size: 30),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Photo lein',
                                style: _t(16.5, w: FontWeight.w700)),
                            const SizedBox(height: 2),
                            Text('Photo wale rate zyada bharosemand hote hain',
                                style: _t(13.5, color: _muted)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      // Neeche: points + jama karein
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.ground,
          border: Border(top: BorderSide(color: _border)),
        ),
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.star_border_rounded,
                      color: _amber, size: 22),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text.rich(
                      TextSpan(
                        style: _t(14.5, color: _muted),
                        children: [
                          const TextSpan(text: 'Rate sahi nikla to '),
                          TextSpan(
                              text: '+10 points',
                              style: _t(14.5, w: FontWeight.w800)),
                          const TextSpan(text: ' milenge'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              FilledButton(
                onPressed: _submit,
                style: FilledButton.styleFrom(
                  backgroundColor: _green,
                  minimumSize: const Size.fromHeight(58),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
                child: Text('Rate jama karein',
                    style: _t(18, color: Colors.white, w: FontWeight.w700)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  BoxDecoration _cardDeco() => BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _border),
      );
}

class _Label extends StatelessWidget {
  const _Label(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(
        text,
        style: _t(13, color: _muted, w: FontWeight.w800)
            .copyWith(letterSpacing: 1.1),
      );
}

class _ShopChip extends StatelessWidget {
  const _ShopChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        decoration: BoxDecoration(
          color: selected ? _green : Colors.white,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: selected ? _green : _border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (selected) ...[
              const Icon(Icons.check_rounded, color: Colors.white, size: 20),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: _t(16,
                  color: selected ? Colors.white : _ink, w: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}

/// "PBS average (Rs 2,687) se Rs 37 kam hai" (arrow + lafz + rang).
class _DiffLine extends StatelessWidget {
  const _DiffLine({required this.item, required this.value});
  final PriceItem item;
  final double value;

  @override
  Widget build(BuildContext context) {
    if (value <= 0) {
      return Text('Apni dukaan ka rate likhein',
          style: _t(14.5, color: _muted, w: FontWeight.w500));
    }
    final diff = value - item.price;
    final IconData icon;
    final Color color;
    final String text;
    if (diff.abs() < 0.5) {
      icon = Icons.remove_rounded;
      color = _muted;
      text = 'PBS average (${_rs(item.price)}) ke barabar hai';
    } else if (diff < 0) {
      icon = Icons.arrow_downward_rounded;
      color = _green;
      text = 'PBS average (${_rs(item.price)}) se ${_rs(diff)} kam hai';
    } else {
      icon = Icons.arrow_upward_rounded;
      color = _orange;
      text = 'PBS average (${_rs(item.price)}) se ${_rs(diff)} zyada hai';
    }
    return Row(
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text, style: _t(14.5, color: color, w: FontWeight.w700)),
        ),
      ],
    );
  }
}

/// "Badlein" dabane par khulne wali list: search box + saari cheezein.
class _ItemPicker extends StatefulWidget {
  const _ItemPicker({required this.items, required this.selectedId});
  final List<PriceItem> items;
  final String selectedId;

  @override
  State<_ItemPicker> createState() => _ItemPickerState();
}

class _ItemPickerState extends State<_ItemPicker> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final q = _q.trim().toLowerCase();
    final list = q.isEmpty
        ? widget.items
        : widget.items.where((i) => i.name.toLowerCase().contains(q)).toList();

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.75,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Cheez chunein',
                  style: AppText.heading(size: 22, color: _ink)),
              const SizedBox(height: 12),
              TextField(
                onChanged: (v) => setState(() => _q = v),
                decoration: InputDecoration(
                  hintText:
                      'Cheez dhoondhein (${widget.items.length} cheezein)',
                  prefixIcon: const Icon(Icons.search_rounded),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: _border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: _border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: _green, width: 1.6),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: list.isEmpty
                    ? Center(
                        child: Text('Koi cheez nahi mili',
                            style: _t(15, color: _muted)),
                      )
                    : ListView.separated(
                        itemCount: list.length,
                        separatorBuilder: (_, __) =>
                            const Divider(height: 1, color: _border),
                        itemBuilder: (_, i) {
                          final it = list[i];
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(it.shortName,
                                style: _t(16, w: FontWeight.w700)),
                            subtitle: Text(it.subtitle,
                                style: _t(13.5, color: _muted)),
                            trailing: it.id == widget.selectedId
                                ? const Icon(Icons.check_circle_rounded,
                                    color: _green)
                                : Text(_rs(it.price),
                                    style: _t(14.5, w: FontWeight.w700)),
                            onTap: () => Navigator.of(context).pop(it),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}