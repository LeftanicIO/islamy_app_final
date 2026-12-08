import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:islamiapp/gen/assets.gen.dart';
import 'package:islamiapp/models/sura_model.dart';
import 'package:islamiapp/tabs/quran_tabs/sura_details_screen.dart';

class SorahListView extends StatelessWidget {
  const SorahListView({
    super.key,
    required this.searchText,
    required this.onSuraSelected,
  });

  final String searchText;
  final ValueChanged<int> onSuraSelected;

  @override
  Widget build(BuildContext context) {
    final query = searchText.trim().toLowerCase();
    final suras = SuraModel.allSuras.where((sura) {
      return sura.suraNameAr.contains(query) ||
          sura.suraNameEn.toLowerCase().contains(query);
    }).toList();

    if (suras.isEmpty) {
      return const Center(
        child: Text(
          'No Surahs Found',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Surah List',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 10),
        Expanded(
          child: ListView.separated(
            itemCount: suras.length,
            itemBuilder: (context, index) =>
                _buildSurahTile(context, suras[index]),
            separatorBuilder: (context, index) =>
                const Divider(color: Colors.white, indent: 44, endIndent: 44),
          ),
        ),
      ],
    );
  }

  Widget _buildSurahTile(BuildContext context, SuraModel sura) {
    return ListTile(
      onTap: () {
        onSuraSelected(int.parse(sura.id));
        Navigator.of(
          context,
        ).pushNamed(SuraDetailsScreen.routeName, arguments: sura);
      },
      minVerticalPadding: 0,
      contentPadding: EdgeInsets.zero,
      leading: Stack(
        alignment: Alignment.center,
        children: [
          SvgPicture.asset(Assets.images.sVGimages.suraNumber),
          Text(
            sura.id,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
      title: Text(
        sura.suraNameEn,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      subtitle: Text(
        '${sura.ayasCount} Verses',
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      trailing: Text(
        sura.suraNameAr,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}
