import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mehngai_tracker/app/theme/app_theme.dart';
import 'package:mehngai_tracker/modules/search/search_view_model.dart';
import 'package:mehngai_tracker/shared/widgets/price_row.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  static const _green = Color(0xFF0B6B4F);
  static const _ink = Color(0xFF12201B);
  static const _muted = Color(0xFF5F6B65);
  static const _border = Color(0xFFE9E6DA);

  @override
  Widget build(BuildContext context) {
    final c = Get.put(SearchViewModel());

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 120),
        children: [
          // Search bar + Cancel
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 54,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: _green, width: 1.6),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.search_rounded, color: _green),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: c.textCtrl,
                          onChanged: c.onChanged,
                          onSubmitted: c.remember,
                          textInputAction: TextInputAction.search,
                          style: AppText.body(size: 17, weight: FontWeight.w500)
                              .copyWith(color: _ink),
                          decoration: InputDecoration(
                            isDense: true,
                            border: InputBorder.none,
                            hintText: 'Atta, chini, pyaz, petrol dhoondhein',
                            hintStyle:
                                AppText.body(size: 16, weight: FontWeight.w400)
                                    .copyWith(color: _muted),
                          ),
                        ),
                      ),
                      Obx(() => c.query.value.isEmpty
                          ? const SizedBox.shrink()
                          : GestureDetector(
                              onTap: c.clear,
                              child: Container(
                                width: 30,
                                height: 30,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFECEAE0),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.close_rounded,
                                    size: 18, color: _ink),
                              ),
                            )),
                    ],
                  ),
                ),
              ),
              Obx(() => c.query.value.isEmpty
                  ? const SizedBox.shrink()
                  : TextButton(
                      onPressed: () {
                        c.clear();
                        FocusScope.of(context).unfocus();
                      },
                      child: Text(
                        'Cancel',
                        style: AppText.body(size: 16, weight: FontWeight.w700)
                            .copyWith(color: _green),
                      ),
                    )),
            ],
          ),
          const SizedBox(height: 14),

          // Pehle dhoondha
          Obx(() {
            if (c.recent.isEmpty) return const SizedBox.shrink();
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Text(
                    'Pehle dhoondha:',
                    style: AppText.body(size: 14, weight: FontWeight.w500)
                        .copyWith(color: _muted),
                  ),
                  const SizedBox(width: 10),
                  for (final r in c.recent)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(999),
                        onTap: () => c.setQuery(r),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 9),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(color: _border),
                          ),
                          child: Text(
                            r,
                            style:
                                AppText.body(size: 15, weight: FontWeight.w600)
                                    .copyWith(color: _ink),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );
          }),

          // Nateeje
          Obx(() {
            final q = c.query.value.trim();
            if (q.isEmpty) return const SizedBox.shrink();
            final list = c.results;

            return Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${list.length} NATEEJE',
                        style: AppText.body(size: 13, weight: FontWeight.w700)
                            .copyWith(color: _muted, letterSpacing: 1.1),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE6F2EC),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          'PBS · 17 Sep',
                          style: AppText.body(size: 12.5, weight: FontWeight.w700)
                              .copyWith(color: _green),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (list.isEmpty)
                    _EmptyResults(query: q)
                  else
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: _border),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        children: [
                          for (var i = 0; i < list.length; i++) ...[
                            if (i > 0)
                              const Divider(height: 1, color: _border),
                            PriceRow(
                              item: list[i],
                              flat: true,
                              highlight: q,
                              onTap: () => c.remember(q),
                            ),
                          ],
                        ],
                      ),
                    ),
                ],
              ),
            );
          }),

          // Categories
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'CATEGORIES',
                style: AppText.body(size: 13, weight: FontWeight.w700)
                    .copyWith(color: _muted, letterSpacing: 1.1),
              ),
              GestureDetector(
                onTap: () {}, // TODO: "Sab cheezein" screen par jayein
                child: Text(
                  'Sab cheezein dekhein',
                  style: AppText.body(size: 14, weight: FontWeight.w700)
                      .copyWith(color: _green),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 2.4,
            children: [
              for (final cat in c.categories)
                Material(
                  color: cat.$2,
                  borderRadius: BorderRadius.circular(18),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () => c.setQuery(cat.$1.split(',').first.trim()),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          cat.$1,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.body(size: 16, weight: FontWeight.w700)
                              .copyWith(color: cat.$3),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EmptyResults extends StatelessWidget {
  const _EmptyResults({required this.query});
  final String query;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: SearchView._border),
      ),
      child: Column(
        children: [
          const Icon(Icons.search_off_rounded,
              size: 34, color: SearchView._muted),
          const SizedBox(height: 8),
          Text(
            '"$query" ka koi rate nahi mila',
            textAlign: TextAlign.center,
            style: AppText.body(size: 16, weight: FontWeight.w600)
                .copyWith(color: SearchView._ink),
          ),
          const SizedBox(height: 4),
          Text(
            'Doosra naam likh kar dekhein, ya neeche category chunein.',
            textAlign: TextAlign.center,
            style: AppText.body(size: 13.5, weight: FontWeight.w400)
                .copyWith(color: SearchView._muted),
          ),
        ],
      ),
    );
  }
}