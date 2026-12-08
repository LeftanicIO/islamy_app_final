import 'package:islamiapp/data/surha_names.dart';

class SuraModel {
  const SuraModel({
    required this.id,
    required this.suraNameAr,
    required this.suraNameEn,
    required this.ayasCount,
  });

  final String id;
  final String suraNameAr;
  final String suraNameEn;
  final String ayasCount;

  static final List<SuraModel> allSuras = List<SuraModel>.unmodifiable(
    List.generate(
      SurhaData.arabicQAuranSuras.length,
      (index) => SuraModel(
        id: '${index + 1}',
        suraNameAr: SurhaData.arabicQAuranSuras[index],
        suraNameEn: SurhaData.englishQuranSurahs[index],
        ayasCount: SurhaData.ayaNumber[index],
      ),
    ),
  );
}
