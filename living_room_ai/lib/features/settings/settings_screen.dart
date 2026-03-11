import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../../core/living_provider.dart';
import '../../theme/living_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: LivingTheme.softSand,
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: Color(0xCCFAF6F1), // warmLinen transparent
        border: null,
        middle: Text('Studio Controls', style: LivingTheme.headlineStyle),
      ),
      child: SafeArea(
        child: Consumer<LivingProvider>(
          builder: (context, provider, child) {
            final settings = provider.settings;
            return ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
              children: [
                _buildSectionHeader('Appearance Mode'),
                _buildSegmentedControl(
                  context,
                  provider,
                  settings.appearanceMode,
                  ['Warm Home', 'Neutral Living', 'Evening Lounge'],
                  (val) {
                    provider.updateSettings(settings.copyWith(appearanceMode: val));
                  },
                ),

                const SizedBox(height: 32),
                _buildSectionHeader('Animation Level'),
                _buildSegmentedControl(
                  context,
                  provider,
                  settings.animationLevel,
                  ['Subtle', 'Balanced', 'Dynamic'],
                  (val) {
                    provider.updateSettings(settings.copyWith(animationLevel: val));
                  },
                ),

                const SizedBox(height: 32),
                _buildSectionHeader('Preferences'),
                Container(
                  decoration: BoxDecoration(
                    color: LivingTheme.warmLinen,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: CupertinoListTile(
                    title: const Text('Haptic Feedback', style: LivingTheme.bodyStyle),
                    trailing: CupertinoSwitch(
                      activeTrackColor: LivingTheme.calmMoss,
                      value: settings.hapticFeedbackEnabled,
                      onChanged: (val) {
                        provider.updateSettings(settings.copyWith(hapticFeedbackEnabled: val));
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 48),
                SizedBox(
                  width: double.infinity,
                  child: CupertinoButton(
                    color: CupertinoColors.systemRed.withAlpha(26), // ~0.1 opacity
                    borderRadius: BorderRadius.circular(16),
                    onPressed: () {
                      _showResetConfirmation(context, provider);
                    },
                    child: const Text(
                      'Reset All Data',
                      style: TextStyle(
                        color: CupertinoColors.systemRed,
                        fontFamily: '.SF Pro Text',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 48),
                const Center(
                  child: Column(
                    children: [
                      Text(
                        'Living Room AI',
                        style: TextStyle(
                          fontFamily: '.SF Pro Text',
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: LivingTheme.deepEspresso,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Social Space Atmosphere Designer\nVersion 1.0.0',
                        textAlign: TextAlign.center,
                        style: LivingTheme.captionStyle,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, left: 8.0),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontFamily: '.SF Pro Text',
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Color(0x993E3328),
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildSegmentedControl(
    BuildContext context,
    LivingProvider provider,
    String currentValue,
    List<String> options,
    Function(String) onChanged,
  ) {
    // Map current value to index
    int initialIndex = options.indexOf(currentValue);
    if (initialIndex == -1) initialIndex = 0;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: LivingTheme.warmLinen,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(8.0),
      child: CupertinoSegmentedControl<int>(
        groupValue: initialIndex,
        selectedColor: LivingTheme.naturalWood,
        unselectedColor: const Color(0x00000000), // Transparent
        borderColor: const Color(0x00000000), // Transparent
        padding: EdgeInsets.zero,
        onValueChanged: (int index) {
          onChanged(options[index]);
        },
        children: {
          for (int i = 0; i < options.length; i++)
            i: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Text(
                options[i],
                style: TextStyle(
                  fontFamily: '.SF Pro Text',
                  fontSize: 13,
                  fontWeight: initialIndex == i ? FontWeight.w600 : FontWeight.w400,
                  color: initialIndex == i ? LivingTheme.softSand : LivingTheme.deepEspresso,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
        },
      ),
    );
  }

  void _showResetConfirmation(BuildContext context, LivingProvider provider) {
    showCupertinoDialog(
      context: context,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          title: const Text('Reset All Data?'),
          content: const Text('This will delete all saved living rooms and reset your preferences. This action cannot be undone.'),
          actions: <Widget>[
            CupertinoDialogAction(
              child: const Text('Cancel', style: TextStyle(color: LivingTheme.deepEspresso)),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            CupertinoDialogAction(
              isDestructiveAction: true,
              child: const Text('Reset Data'),
              onPressed: () {
                provider.clearAllData();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
