import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamiapp/common/app_colors.dart';
import 'package:islamiapp/gen/assets.gen.dart';
import 'package:islamiapp/models/sura_model.dart';

class SuraDetailsScreen extends StatefulWidget {
  const SuraDetailsScreen({super.key});

  static const String routeName = '/SurahDetails';

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  SuraModel? _sura;
  List<String> _ayat = const [];
  bool _isLoading = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_sura != null) {
      return;
    }

    final arguments = ModalRoute.of(context)?.settings.arguments;
    if (arguments is! SuraModel) {
      _isLoading = false;
      return;
    }

    _sura = arguments;
    _loadSuraContent(arguments.id);
  }

  @override
  Widget build(BuildContext context) {
    final sura = _sura;

    if (sura == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Surah')),
        body: const Center(
          child: Text(
            'Unable to load this surah.',
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(sura.suraNameEn)),
      body: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Assets.images.appimg.suradetilbg.path),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              sura.suraNameAr,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.goldColor,
                fontSize: 24,
              ),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.goldColor,
                      ),
                    )
                  : ListView(
                      children: [
                        RichText(
                          textDirection: TextDirection.rtl,
                          textAlign: TextAlign.justify,
                          text: TextSpan(
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.goldColor,
                              fontSize: 20,
                              height: 2,
                            ),
                            children: List.generate(
                              _ayat.length,
                              (index) => TextSpan(
                                text: '${_ayat[index]} (${index + 1}) ',
                              ),
                            ),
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

  Future<void> _loadSuraContent(String id) async {
    try {
      final data = await rootBundle.loadString('assets/suras/$id.txt');
      if (!mounted) {
        return;
      }

      setState(() {
        _ayat = data.trim().split('\n');
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() => _isLoading = false);
    }
  }
}
