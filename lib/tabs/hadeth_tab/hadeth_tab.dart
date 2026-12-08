import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamiapp/common/app_colors.dart';
import 'package:islamiapp/gen/assets.gen.dart';
import 'package:islamiapp/gen/fonts.gen.dart';
import 'package:islamiapp/models/hadeeth_model.dart';
import 'package:islamiapp/widgets/tab_bgwidget.dart';

class HadethTab extends StatefulWidget {
  const HadethTab({super.key});

  @override
  State<HadethTab> createState() => _HadethTabState();
}

class _HadethTabState extends State<HadethTab> {
  final List<HadeethModel> _ahadeth = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadHadeeth();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        QtabbgWidget(imagePath: Assets.images.appimg.hadethbg.path),
        SafeArea(
          child: Column(
            children: [
              Image.asset(Assets.images.appimg.quranheader.path),
              const SizedBox(height: 30),
              if (_isLoading)
                const Expanded(
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppColors.goldColor,
                    ),
                  ),
                )
              else if (_ahadeth.isEmpty)
                const Expanded(
                  child: Center(
                    child: Text(
                      'Unable to load hadiths.',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                )
              else
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return CarouselSlider.builder(
                        itemCount: _ahadeth.length,
                        options: CarouselOptions(
                          height: constraints.maxHeight,
                          autoPlay: true,
                          enlargeCenterPage: true,
                        ),
                        itemBuilder: (context, index, realIndex) => Card(
                          color: AppColors.goldColor,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Image.asset(
                                  Assets.images.appimg.hadethcard.path,
                                  fit: BoxFit.fill,
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                    top: 50,
                                    bottom: 60,
                                    left: 20,
                                    right: 20,
                                  ),
                                  child: Column(
                                    children: [
                                      Text(
                                        _ahadeth[index].hadethName,
                                        textDirection: TextDirection.rtl,
                                        style: const TextStyle(
                                          fontSize: 24,
                                          fontFamily: FontFamily.jannah,
                                          color: Colors.black,
                                        ),
                                      ),
                                      Expanded(
                                        child: SingleChildScrollView(
                                          child: Text(
                                            _ahadeth[index].content.join('\n'),
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontFamily: FontFamily.jannah,
                                              color: Colors.black,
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
                        ),
                      );
                    },
                  ),
                ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _loadHadeeth() async {
    final List<HadeethModel> loaded = [];

    try {
      for (var i = 1; i <= 50; i++) {
        final text = (await rootBundle.loadString(
          'assets/Hadeeth/h$i.txt',
        )).trim();
        final lines = text.split('\n');

        loaded.add(
          HadeethModel(
            hadethName: lines.first,
            content: lines.skip(1).toList(),
          ),
        );
      }
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() => _isLoading = false);
      return;
    }

    if (!mounted) {
      return;
    }

    setState(() {
      _ahadeth
        ..clear()
        ..addAll(loaded);
      _isLoading = false;
    });
  }
}
