import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';

class EqualizerScreen extends StatefulWidget {
  const EqualizerScreen({super.key});

  @override
  State<EqualizerScreen> createState() => _EqualizerScreenState();
}

class _EqualizerScreenState extends State<EqualizerScreen> {
  List<double> _bandValues = [0.5, 0.5, 0.5, 0.5, 0.5];
  String _selectedPreset = 'Normal';

  final Map<String, List<double>> _presets = {
    'Normal': [0.5, 0.5, 0.5, 0.5, 0.5],
    'Pop': [0.7, 0.6, 0.5, 0.4, 0.3],
    'Rock': [0.8, 0.4, 0.3, 0.4, 0.8],
    'Jazz': [0.4, 0.5, 0.6, 0.5, 0.4],
    'Bass Boost': [0.9, 0.7, 0.5, 0.4, 0.3],
    'Electronic': [0.8, 0.5, 0.4, 0.7, 0.9],
  };

  @override
  void initState() {
    super.initState();
    _loadPreset();
  }

  Future<void> _loadPreset() async {
    final prefs = await SharedPreferences.getInstance();
    final savedPreset = prefs.getString('eq_preset') ?? 'Normal';
    if (_presets.containsKey(savedPreset)) {
      setState(() {
        _selectedPreset = savedPreset;
        _bandValues = List.from(_presets[savedPreset]!);
      });
    }
  }

  Future<void> _applyPreset(String preset) async {
    setState(() {
      _selectedPreset = preset;
      _bandValues = List.from(_presets[preset]!);
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('eq_preset', preset);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ecualizador'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          // Visualizer placeholder
          Container(
            height: 150,
            margin: const EdgeInsets.symmetric(horizontal: 24),
            decoration: BoxDecoration(
              color: AppTheme.cardColor,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(20, (index) {
                return Container(
                  width: 6,
                  height: 40 + (index % 5) * 20.0,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(3),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 40),
          // Bands
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(5, (index) {
                return Column(
                  children: [
                    Text('${(60 * (index + 1))}Hz', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    const SizedBox(height: 10),
                    Expanded(
                      child: RotatedBox(
                        quarterTurns: 3,
                        child: SliderTheme(
                          data: SliderThemeData(
                            trackHeight: 4,
                            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
                            overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
                            activeTrackColor: AppTheme.primaryColor,
                            inactiveTrackColor: Colors.white10,
                            thumbColor: AppTheme.primaryColor,
                          ),
                          child: Slider(
                            value: _bandValues[index],
                            onChanged: (val) {
                              setState(() {
                                _bandValues[index] = val;
                                _selectedPreset = 'Manual';
                              });
                            },
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text('${(_bandValues[index] * 12 - 6).toInt()}dB', style: const TextStyle(fontSize: 12)),
                  ],
                );
              }),
            ),
          ),
          const SizedBox(height: 20),
          // Presets
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: _presets.keys.map((preset) {
                final isSelected = _selectedPreset == preset;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: ChoiceChip(
                    label: Text(preset),
                    selected: isSelected,
                    onSelected: (_) => _applyPreset(preset),
                    selectedColor: AppTheme.primaryColor,
                    labelStyle: TextStyle(color: isSelected ? Colors.black : Colors.white),
                    backgroundColor: AppTheme.cardColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
