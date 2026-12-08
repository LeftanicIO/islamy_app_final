import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islamiapp/common/app_colors.dart';
import 'package:islamiapp/data/caching_keys.dart';
import 'package:islamiapp/gen/assets.gen.dart';
import 'package:islamiapp/models/sura_model.dart';
import 'package:islamiapp/tabs/quran_tabs/Views/most_recent.dart';
import 'package:islamiapp/tabs/quran_tabs/Views/sorah_list_view.dart';
import 'package:islamiapp/widgets/tab_bgwidget.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuranTabs extends StatefulWidget {
  const QuranTabs({super.key});

  @override
  State<QuranTabs> createState() => _QuranTabsState();
}

class _QuranTabsState extends State<QuranTabs> {
  static const OutlineInputBorder _inputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(10)),
    borderSide: BorderSide(color: AppColors.goldColor),
  );

  String _searchText = '';
  List<int> _mostRecentIds = <int>[];

  @override
  void initState() {
    super.initState();
    _readMostRecent();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        QtabbgWidget(imagePath: Assets.images.appimg.quranbg.path),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.asset(Assets.images.appimg.quranheader.path),
                ),
                const SizedBox(height: 20),
                TextField(
                  onChanged: (value) => setState(() => _searchText = value),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: AppColors.blackColor.withValues(alpha: 0.7),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(14),
                      child: SvgPicture.asset(
                        Assets.images.sVGimages.quranicon,
                        width: 18,
                        height: 18,
                        colorFilter: const ColorFilter.mode(
                          AppColors.goldColor,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                    hintText: 'Search Surah',
                    hintStyle: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                    enabledBorder: _inputBorder,
                    focusedBorder: _inputBorder,
                    border: _inputBorder,
                  ),
                ),
                const SizedBox(height: 20),
                if (_mostRecentIds.isNotEmpty) ...[
                  MostRecentViews(suraIds: _mostRecentIds),
                  const SizedBox(height: 20),
                ],
                Expanded(
                  child: SorahListView(
                    searchText: _searchText,
                    onSuraSelected: _addToMostRecent,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _readMostRecent() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList(CachingKeys.mostRecent) ?? const [];
    final maxId = SuraModel.allSuras.length;
    final ids = stored
        .map(int.tryParse)
        .whereType<int>()
        .where((id) => id >= 1 && id <= maxId)
        .take(5)
        .toList();

    if (!mounted) {
      return;
    }

    setState(() => _mostRecentIds = ids);
  }

  Future<void> _addToMostRecent(int suraId) async {
    setState(() {
      _mostRecentIds
        ..remove(suraId)
        ..insert(0, suraId);

      if (_mostRecentIds.length > 5) {
        _mostRecentIds.removeLast();
      }
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      CachingKeys.mostRecent,
      _mostRecentIds.map((id) => id.toString()).toList(),
    );
  }
}
