import 'package:flutter/material.dart';
import 'package:islamiapp/gen/assets.gen.dart';
import 'package:islamiapp/widgets/radio_station_card.dart';
import 'package:islamiapp/widgets/radio_tab_button.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  static const List<String> _radioStations = [
    'Ibrahim Al-Akdar',
    'Akram Alalaqmi',
    'Majed Al-Enezi',
    'Malik shaibat Alhamed',
  ];

  static const List<String> _reciters = [
    'Mahmoud Khalil Al-Husary',
    'Mohamed Siddiq Al-Minshawi',
    'Abdul Basit Abdus Samad',
    'Mishary Rashid Alafasy',
  ];

  int? _playingIndex;
  int _selectedTab = 0;

  List<String> get _currentList =>
      _selectedTab == 0 ? _radioStations : _reciters;

  void _changeTab(int index) {
    setState(() {
      _selectedTab = index;
      _playingIndex = null;
    });
  }

  void _togglePlay(int index) {
    setState(() {
      _playingIndex = _playingIndex == index ? null : index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(Assets.images.appimg.rbg.path, fit: BoxFit.cover),
          SafeArea(
            child: Column(
              children: [
                Image.asset(
                  Assets.images.appimg.quranheader.path,
                  width: double.infinity,
                  height: 135,
                  fit: BoxFit.contain,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Column(
                      children: [
                        const SizedBox(height: 10),
                        Container(
                          height: 48,
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: RadioTabButton(
                                  title: 'Radio',
                                  selected: _selectedTab == 0,
                                  onTap: () => _changeTab(0),
                                ),
                              ),
                              Expanded(
                                child: RadioTabButton(
                                  title: 'Reciters',
                                  selected: _selectedTab == 1,
                                  onTap: () => _changeTab(1),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        Expanded(
                          child: ListView.separated(
                            padding: const EdgeInsets.only(bottom: 15),
                            itemCount: _currentList.length,
                            separatorBuilder: (context, index) =>
                                const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              return RadioStationCard(
                                stationName: _currentList[index],
                                isPlaying: _playingIndex == index,
                                onPressed: () => _togglePlay(index),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
