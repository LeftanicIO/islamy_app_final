import 'package:flutter/material.dart';
import 'package:islamiapp/common/app_colors.dart';
import 'package:islamiapp/gen/assets.gen.dart';
import 'package:islamiapp/models/sura_model.dart';

class MostRecentViews extends StatelessWidget {
  const MostRecentViews({super.key, required this.suraIds});

  final List<int> suraIds;

  @override
  Widget build(BuildContext context) {
    final suras = SuraModel.allSuras;
    final recent = suraIds
        .where((id) => id >= 1 && id <= suras.length)
        .map((id) => suras[id - 1])
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Most Recently',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 150,
          child: ListView.builder(
            itemCount: recent.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final sura = recent[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 5),
                color: AppColors.goldColor,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            sura.suraNameEn,
                            style: const TextStyle(
                              color: AppColors.blackColor,
                              fontWeight: FontWeight.w700,
                              fontSize: 24,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            sura.suraNameAr,
                            style: const TextStyle(
                              color: AppColors.blackColor,
                              fontWeight: FontWeight.w700,
                              fontSize: 24,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            '${sura.ayasCount} Verses',
                            style: const TextStyle(
                              color: AppColors.blackColor,
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      Image.asset(
                        Assets.images.appimg.mostrecent.path,
                        width: 150,
                        fit: BoxFit.cover,
                      ),
                    ],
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
