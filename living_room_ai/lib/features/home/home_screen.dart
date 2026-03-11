import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../../core/living_provider.dart';
import '../../theme/living_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: LivingTheme.softSand,
      child: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LivingTheme.warmAmbientGradient,
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Header
                  const Text(
                    'Living Studio',
                    style: LivingTheme.titleStyle,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Design the heart of your home.',
                    style: LivingTheme.subtitleStyle,
                  ),
                  const SizedBox(height: 40),

                  // Hero Card
                  Consumer<LivingProvider>(
                    builder: (context, provider, child) {
                      final lastProject = provider.lastProject;

                      if (lastProject == null) {
                        return _buildEmptyHeroCard(context, provider);
                      }

                      return _buildHeroCard(context, provider, lastProject);
                    },
                  ),
                  const SizedBox(height: 32),

                  // Quick Actions
                  Row(
                    children: [
                      Expanded(
                        child: CupertinoButton(
                          color: LivingTheme.softClay,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          borderRadius: BorderRadius.circular(16),
                          onPressed: () {
                            Provider.of<LivingProvider>(context, listen: false).setTabIndex(1);
                          },
                          child: const Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(CupertinoIcons.add, color: LivingTheme.deepEspresso),
                              SizedBox(height: 8),
                              Text(
                                'New Room',
                                style: TextStyle(
                                  color: LivingTheme.deepEspresso,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: CupertinoButton(
                          color: LivingTheme.softClay,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          borderRadius: BorderRadius.circular(16),
                          onPressed: () {
                            Provider.of<LivingProvider>(context, listen: false).setTabIndex(2);
                          },
                          child: const Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(CupertinoIcons.folder, color: LivingTheme.deepEspresso),
                              SizedBox(height: 8),
                              Text(
                                'History',
                                style: TextStyle(
                                  color: LivingTheme.deepEspresso,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),

                  // Inspiration Carousel
                  const Text(
                    'Inspiration',
                    style: LivingTheme.headlineStyle,
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 200,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      clipBehavior: Clip.none,
                      children: const [
                        _InspirationCard(
                          title: 'Scandinavian Living Room',
                          icon: CupertinoIcons.wind,
                          color: Color(0xFFDCD1C4),
                        ),
                        SizedBox(width: 16),
                        _InspirationCard(
                          title: 'Fireplace Lounge',
                          icon: CupertinoIcons.flame,
                          color: Color(0xFFC49A76),
                        ),
                        SizedBox(width: 16),
                        _InspirationCard(
                          title: 'Cozy Natural',
                          icon: CupertinoIcons.leaf_arrow_circlepath,
                          color: Color(0xFFA5B899),
                        ),
                        SizedBox(width: 16),
                        _InspirationCard(
                          title: 'Entertainment Focus',
                          icon: CupertinoIcons.tv,
                          color: Color(0xFF8B807A),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40), // Bottom padding
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyHeroCard(BuildContext context, LivingProvider provider) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: LivingTheme.glassCardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Welcome to your Studio',
            style: LivingTheme.headlineStyle,
          ),
          const SizedBox(height: 12),
          const Text(
            'Create a beautiful social environment that reflects your style and comfort.',
            style: LivingTheme.bodyStyle,
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: CupertinoButton(
              color: LivingTheme.naturalWood,
              borderRadius: BorderRadius.circular(20),
              onPressed: () {
                provider.setTabIndex(1); // Go to Studio
              },
              child: const Text('Start Designing', style: LivingTheme.buttonTextStyle),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroCard(BuildContext context, LivingProvider provider, lastProject) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: LivingTheme.glassCardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Last Project',
            style: LivingTheme.captionStyle,
          ),
          const SizedBox(height: 8),
          Text(
            lastProject.name,
            style: LivingTheme.headlineStyle,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildMetric('Style', lastProject.livingStyle),
              _buildMetric('Comfort', '${lastProject.comfortScore}/100'),
              _buildMetric('Social', '${lastProject.socialLayoutRating}/100'),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: CupertinoButton(
              color: LivingTheme.naturalWood,
              borderRadius: BorderRadius.circular(20),
              onPressed: () {
                provider.setTabIndex(1); // Go to Studio
              },
              child: const Text('Continue Designing', style: LivingTheme.buttonTextStyle),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetric(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: LivingTheme.captionStyle,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontFamily: '.SF Pro Text',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: LivingTheme.deepEspresso,
          ),
        ),
      ],
    );
  }
}

class _InspirationCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;

  const _InspirationCard({
    required this.title,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Provider.of<LivingProvider>(context, listen: false).setTabIndex(1);
      },
      child: Container(
        width: 160,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(24),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1A000000),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: Color(0x33FFFFFF),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: LivingTheme.deepEspresso,
                size: 24,
              ),
            ),
            Text(
              title,
              style: const TextStyle(
                fontFamily: '.SF Pro Text',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: LivingTheme.deepEspresso,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
