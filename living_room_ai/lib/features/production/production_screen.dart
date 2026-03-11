import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'dart:math';
import '../../core/living_provider.dart';
import '../../models/living_models.dart';
import '../../theme/living_theme.dart';

class ProductionScreen extends StatefulWidget {
  const ProductionScreen({super.key});

  @override
  State<ProductionScreen> createState() => _ProductionScreenState();
}

class _ProductionScreenState extends State<ProductionScreen> {
  bool _isUploading = false;
  bool _hasUploaded = false;
  bool _isSimulating = false;
  bool _showFinalReview = false;
  bool _showComparison = false;

  final ScrollController _scrollController = ScrollController();

  void _simulateUpload() {
    setState(() {
      _isUploading = true;
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isUploading = false;
          _hasUploaded = true;
        });
      }
    });
  }

  void _startSimulation() {
    setState(() {
      _isSimulating = true;
    });
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        setState(() {
          _isSimulating = false;
          _showFinalReview = true;
        });
      }
    });
  }

  void _toggleComparison() {
    setState(() {
      _showComparison = !_showComparison;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: LivingTheme.softSand,
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: Color(0xCCFAF6F1), // warmLinen transparent
        border: null,
        middle: Text('Living Studio', style: LivingTheme.headlineStyle),
      ),
      child: SafeArea(
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    if (_isSimulating) {
      return _buildSimulationStep();
    }

    if (_showFinalReview) {
      return _buildFinalReviewStep();
    }

    if (_showComparison) {
      return _buildCompareStep();
    }

    if (!_hasUploaded) {
      return _buildUploadStep();
    }

    // Fluid Modular Interface
    return ListView(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(vertical: 24.0),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Social Layout Blueprint', style: LivingTheme.titleStyle),
              const SizedBox(height: 8),
              const Text('Define the core zones for conversation and relaxation.', style: LivingTheme.bodyStyle),
            ],
          ),
        ),
        const SizedBox(height: 24),
        _buildLayoutBlueprintModule(),
        const SizedBox(height: 48),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Seating Setup', style: LivingTheme.titleStyle),
              const SizedBox(height: 8),
              const Text('Choose your primary conversation arrangement.', style: LivingTheme.bodyStyle),
            ],
          ),
        ),
        const SizedBox(height: 24),
        _buildSeatingModule(),
        const SizedBox(height: 48),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Entertainment Area', style: LivingTheme.titleStyle),
              const SizedBox(height: 8),
              const Text('Configure your media and entertainment focus.', style: LivingTheme.bodyStyle),
            ],
          ),
        ),
        const SizedBox(height: 24),
        _buildEntertainmentModule(),
        const SizedBox(height: 48),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Decor & Comfort', style: LivingTheme.titleStyle),
              const SizedBox(height: 8),
              const Text('Add personality and warmth to your living space.', style: LivingTheme.bodyStyle),
            ],
          ),
        ),
        const SizedBox(height: 24),
        _buildDecorModule(),
        const SizedBox(height: 48),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Mood Lighting', style: LivingTheme.titleStyle),
              const SizedBox(height: 8),
              const Text('Set the perfect atmosphere with light.', style: LivingTheme.bodyStyle),
            ],
          ),
        ),
        const SizedBox(height: 24),
        _buildLightingModule(),
        const SizedBox(height: 48),

        // Actions
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: CupertinoButton(
                  color: LivingTheme.softClay,
                  borderRadius: BorderRadius.circular(20),
                  onPressed: _toggleComparison,
                  child: const Text('Compare Results', style: TextStyle(color: LivingTheme.deepEspresso, fontWeight: FontWeight.w600)),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: CupertinoButton(
                  color: LivingTheme.naturalWood,
                  borderRadius: BorderRadius.circular(20),
                  onPressed: _startSimulation,
                  child: const Text('Simulate Atmosphere', style: LivingTheme.buttonTextStyle),
                ),
              ),
              const SizedBox(height: 48),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLayoutBlueprintModule() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24.0),
      height: 300,
      width: double.infinity,
      decoration: BoxDecoration(
        color: LivingTheme.warmLinen,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: LivingTheme.softClay),
      ),
      child: Stack(
        children: [
          // Mock grid blueprint
          Positioned.fill(
            child: Opacity(
              opacity: 0.1,
              child: Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage('https://via.placeholder.com/400x400.png?text=Blueprint+Grid'),
                    repeat: ImageRepeat.repeat,
                  ),
                ),
              ),
            ),
          ),
          const Center(
            child: Text('Drag to define zones', style: LivingTheme.captionStyle),
          ),
        ],
      ),
    );
  }

  Widget _buildSeatingModule() {
    return SizedBox(
      height: 200,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        children: [
          _buildHorizontalOptionCard('Sectional Sofa', CupertinoIcons.rectangle_fill),
          const SizedBox(width: 16),
          _buildHorizontalOptionCard('Modern 3-Seat', CupertinoIcons.rectangle_grid_1x2_fill),
          const SizedBox(width: 16),
          _buildHorizontalOptionCard('Curved Convo', CupertinoIcons.circle_fill),
        ],
      ),
    );
  }

  Widget _buildHorizontalOptionCard(String title, IconData icon) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(16),
      decoration: LivingTheme.glassCardDecoration.copyWith(
        border: Border.all(color: LivingTheme.softClay.withAlpha(76)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: LivingTheme.softSand,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: LivingTheme.naturalWood, size: 32),
          ),
          const SizedBox(height: 16),
          Text(title, style: LivingTheme.headlineStyle.copyWith(fontSize: 16), textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget _buildEntertainmentModule() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          _buildOptionCard('TV Wall', 'Classic media center setup', CupertinoIcons.tv),
          const SizedBox(height: 16),
          _buildOptionCard('Built-in Cabinet', 'Seamless storage and display', CupertinoIcons.square_stack_3d_up),
          const SizedBox(height: 16),
          _buildOptionCard('Projector Setup', 'Cinematic hosting experience', CupertinoIcons.videocam_circle),
          const SizedBox(height: 16),
          _buildOptionCard('Minimal Art Wall', 'Focus on conversation, not screens', CupertinoIcons.paintbrush),
        ],
      ),
    );
  }

  Widget _buildDecorModule() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          _buildToggleCard('Indoor Plants', 'Bring natural life indoors', CupertinoIcons.leaf_arrow_circlepath, true),
          const SizedBox(height: 16),
          _buildToggleCard('Bookshelf Wall', 'Cozy intellectual atmosphere', CupertinoIcons.book, false),
          const SizedBox(height: 16),
          _buildToggleCard('Accent Rugs', 'Define zones with texture', CupertinoIcons.rectangle_on_rectangle_angled, true),
          const SizedBox(height: 16),
          _buildToggleCard('Coffee Table Decor', 'Curated centerpieces', CupertinoIcons.circle_grid_hex_fill, true),
        ],
      ),
    );
  }

  Widget _buildLightingModule() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSliderCard('Warmth Level', CupertinoIcons.sun_max, 0.7),
          const SizedBox(height: 16),
          _buildSliderCard('Ambient Brightness', CupertinoIcons.lightbulb, 0.5),
          const SizedBox(height: 16),
          _buildSliderCard('Accent Lighting', CupertinoIcons.sparkles, 0.3),
          const SizedBox(height: 32),

          const Text('Lighting Presets', style: LivingTheme.headlineStyle),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildPresetChip('Cozy Warm', true),
                const SizedBox(width: 8),
                _buildPresetChip('Evening Lounge', false),
                const SizedBox(width: 8),
                _buildPresetChip('Daylight', false),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompareStep() {
    return Stack(
      key: const ValueKey('step_6'),
      children: [
        // Mock After Image
        Positioned.fill(
          child: Container(
            color: LivingTheme.softClay,
            child: const Center(
              child: Text('After Design', style: LivingTheme.headlineStyle),
            ),
          ),
        ),

        // Before / After slider logic can be mocked here with standard UI
        Positioned(
          top: 0,
          bottom: 0,
          left: 0,
          right: MediaQuery.of(context).size.width / 2, // 50% split
          child: Container(
            color: LivingTheme.deepEspresso,
            child: const Center(
              child: Text('Before Design', style: TextStyle(color: LivingTheme.softSand, fontWeight: FontWeight.bold)),
            ),
          ),
        ),

        // Slider Line
        Positioned(
          top: 0,
          bottom: 0,
          left: MediaQuery.of(context).size.width / 2 - 2,
          child: Container(
            width: 4,
            color: LivingTheme.softSand,
          ),
        ),
        Positioned(
          top: MediaQuery.of(context).size.height / 2 - 20,
          left: MediaQuery.of(context).size.width / 2 - 20,
          child: Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: LivingTheme.softSand,
              shape: BoxShape.circle,
            ),
            child: const Icon(CupertinoIcons.arrow_left_right, color: LivingTheme.deepEspresso, size: 20),
          ),
        ),

        // Close Compare Button
        Positioned(
          top: 24,
          right: 24,
          child: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: _toggleComparison,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: LivingTheme.softSand,
                shape: BoxShape.circle,
              ),
              child: const Icon(CupertinoIcons.xmark, color: LivingTheme.deepEspresso),
            ),
          ),
        ),

        // Bottom Button
        Positioned(
          bottom: 24,
          left: 24,
          right: 24,
          child: SizedBox(
            width: double.infinity,
            child: CupertinoButton(
              color: LivingTheme.naturalWood,
              borderRadius: BorderRadius.circular(20),
              onPressed: () {
                _toggleComparison();
                _startSimulation();
              },
              child: const Text('Simulate Atmosphere', style: LivingTheme.buttonTextStyle),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSimulationStep() {
    return Container(
      key: const ValueKey('step_7'),
      width: double.infinity,
      color: LivingTheme.deepEspresso,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CupertinoActivityIndicator(radius: 20, color: LivingTheme.softSand),
          const SizedBox(height: 24),
          Text(
            'Creating living atmosphere...',
            style: LivingTheme.headlineStyle.copyWith(color: LivingTheme.softSand),
          ),
        ],
      ),
    );
  }

  Widget _buildFinalReviewStep() {
    return Padding(
      key: const ValueKey('step_8'),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Final Living Room', style: LivingTheme.titleStyle),
          const SizedBox(height: 8),
          const Text('Review your social space design.', style: LivingTheme.bodyStyle),
          const SizedBox(height: 32),

          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: LivingTheme.softClay,
                borderRadius: BorderRadius.circular(30),
                image: const DecorationImage(
                  image: NetworkImage('https://via.placeholder.com/600x400.png?text=Final+Design'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      LivingTheme.deepEspresso.withAlpha(204), // ~0.8 opacity
                      Color(0x00000000), // Transparent
                    ],
                  ),
                ),
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Design Metrics', style: TextStyle(color: LivingTheme.softSand, fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    _buildMetricRow('Comfort Score', '95/100'),
                    const SizedBox(height: 8),
                    _buildMetricRow('Social Layout Rating', '98/100'),
                    const SizedBox(height: 8),
                    _buildMetricRow('Atmosphere Warmth', 'High'),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: CupertinoButton(
              color: LivingTheme.naturalWood,
              borderRadius: BorderRadius.circular(20),
              onPressed: () {
                final newProject = LivingProject(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  name: 'Living Design ${Random().nextInt(1000)}',
                  livingStyle: 'Cozy Modern',
                  comfortScore: 95,
                  socialLayoutRating: 98,
                  lastModified: DateTime.now(),
                  imagePath: 'mock_path',
                );
                Provider.of<LivingProvider>(context, listen: false).addProject(newProject);

                // Return to Studio start
                setState(() {
                  _hasUploaded = false;
                  _showFinalReview = false;
                });
                // Switch back to Home
                Provider.of<LivingProvider>(context, listen: false).setTabIndex(0);
              },
              child: const Text('Save Design', style: LivingTheme.buttonTextStyle),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: CupertinoButton(
              color: const Color(0x00000000),
              onPressed: () {
                setState(() {
                  _showFinalReview = false;
                });
              },
              child: const Text('Edit Again', style: TextStyle(color: LivingTheme.deepEspresso)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: LivingTheme.softSand, fontSize: 14)),
        Text(value, style: const TextStyle(color: LivingTheme.softSand, fontSize: 14, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildSliderCard(String title, IconData icon, double initialValue) {
    double sliderValue = initialValue;
    return StatefulBuilder(
      builder: (context, setState) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: LivingTheme.glassCardDecoration,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, color: LivingTheme.naturalWood, size: 20),
                  const SizedBox(width: 8),
                  Text(title, style: LivingTheme.headlineStyle),
                ],
              ),
              const SizedBox(height: 16),
              CupertinoSlider(
                value: sliderValue,
                activeColor: LivingTheme.naturalWood,
                thumbColor: LivingTheme.softSand,
                onChanged: (value) {
                  setState(() {
                    sliderValue = value;
                  });
                },
              ),
            ],
          ),
        );
      }
    );
  }

  Widget _buildPresetChip(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? LivingTheme.naturalWood : LivingTheme.softSand,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isSelected ? LivingTheme.naturalWood : LivingTheme.softClay),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: '.SF Pro Text',
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: isSelected ? LivingTheme.softSand : LivingTheme.deepEspresso,
        ),
      ),
    );
  }

  Widget _buildToggleCard(String title, String subtitle, IconData icon, bool initialValue) {
    bool isSwitched = initialValue;
    return StatefulBuilder(
      builder: (context, setState) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: LivingTheme.glassCardDecoration.copyWith(
            border: Border.all(color: LivingTheme.softClay.withAlpha(76)), // ~0.3 opacity
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: LivingTheme.softSand,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: LivingTheme.naturalWood),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: LivingTheme.headlineStyle),
                    const SizedBox(height: 4),
                    Text(subtitle, style: LivingTheme.captionStyle),
                  ],
                ),
              ),
              CupertinoSwitch(
                value: isSwitched,
                activeTrackColor: LivingTheme.calmMoss,
                onChanged: (value) {
                  setState(() {
                    isSwitched = value;
                  });
                },
              ),
            ],
          ),
        );
      }
    );
  }

  Widget _buildOptionCard(String title, String subtitle, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: LivingTheme.glassCardDecoration.copyWith(
        border: Border.all(color: LivingTheme.softClay.withAlpha(76)), // ~0.3 opacity
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: LivingTheme.softSand,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: LivingTheme.naturalWood),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: LivingTheme.headlineStyle),
                const SizedBox(height: 4),
                Text(subtitle, style: LivingTheme.captionStyle),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadStep() {
    return Padding(
      key: const ValueKey('step_0'),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Upload your living space.',
            style: LivingTheme.titleStyle,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          const Text(
            'We will analyze your room layout, lighting, and structure to create the perfect social environment.',
            style: LivingTheme.bodyStyle,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 48),
          GestureDetector(
            onTap: _isUploading ? null : _simulateUpload,
            child: Container(
              height: 240,
              width: double.infinity,
              decoration: BoxDecoration(
                color: LivingTheme.warmLinen,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: LivingTheme.softClay,
                  width: 2,
                ),
              ),
              child: Center(
                child: _isUploading
                    ? const CupertinoActivityIndicator(radius: 20)
                    : const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            CupertinoIcons.camera_fill,
                            size: 48,
                            color: LivingTheme.naturalWood,
                          ),
                          SizedBox(height: 16),
                          Text(
                            'Tap to Select Photo',
                            style: LivingTheme.headlineStyle,
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
