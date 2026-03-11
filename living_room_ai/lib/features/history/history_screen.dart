import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../../core/living_provider.dart';
import '../../models/living_models.dart';
import '../../theme/living_theme.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  int _filterIndex = 0; // 0 = Newest, 1 = Comfort, 2 = Layout

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: LivingTheme.softSand,
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: Color(0xCCFAF6F1), // warmLinen transparent
        border: null,
        middle: Text('Living Archive', style: LivingTheme.headlineStyle),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Segmented Control Filter
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                child: CupertinoSegmentedControl<int>(
                  groupValue: _filterIndex,
                  selectedColor: LivingTheme.naturalWood,
                  unselectedColor: LivingTheme.softSand,
                  borderColor: LivingTheme.naturalWood,
                  onValueChanged: (int val) {
                    setState(() {
                      _filterIndex = val;
                    });
                  },
                  children: const {
                    0: Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text('Newest')),
                    1: Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text('Comfort')),
                    2: Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text('Layout')),
                  },
                ),
              ),
            ),

            // List View
            Expanded(
              child: Consumer<LivingProvider>(
                builder: (context, provider, child) {
                  var history = List<LivingProject>.from(provider.history);

                  if (history.isEmpty) {
                    return const Center(
                      child: Text('No saved designs yet.', style: LivingTheme.bodyStyle),
                    );
                  }

                  // Sorting Logic
                  if (_filterIndex == 0) {
                    // Newest first
                    history.sort((a, b) => b.lastModified.compareTo(a.lastModified));
                  } else if (_filterIndex == 1) {
                    // Comfort Score
                    history.sort((a, b) => b.comfortScore.compareTo(a.comfortScore));
                  } else if (_filterIndex == 2) {
                    // Social Layout
                    history.sort((a, b) => b.socialLayoutRating.compareTo(a.socialLayoutRating));
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
                    itemCount: history.length,
                    itemBuilder: (context, index) {
                      final project = history[index];
                      return _buildHistoryCard(context, provider, project);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryCard(BuildContext context, LivingProvider provider, LivingProject project) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Container(
        decoration: LivingTheme.glassCardDecoration,
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Placeholder
            Container(
              height: 200,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage('https://via.placeholder.com/600x400.png?text=Living+Room'),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Details
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(project.name, style: LivingTheme.headlineStyle),
                      GestureDetector(
                        onTap: () {
                          _showDeleteConfirmation(context, provider, project.id);
                        },
                        child: const Icon(CupertinoIcons.trash, color: CupertinoColors.systemRed, size: 20),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('${project.livingStyle} • Score: ${project.comfortScore}', style: LivingTheme.bodyStyle),
                  const SizedBox(height: 4),
                  Text(
                    'Created: ${project.lastModified.toLocal().toString().split(' ')[0]}',
                    style: LivingTheme.captionStyle,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, LivingProvider provider, String id) {
    showCupertinoDialog(
      context: context,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          title: const Text('Delete Design?'),
          content: const Text('This will permanently remove the living room design from your archive.'),
          actions: <Widget>[
            CupertinoDialogAction(
              child: const Text('Cancel', style: TextStyle(color: LivingTheme.deepEspresso)),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            CupertinoDialogAction(
              isDestructiveAction: true,
              child: const Text('Delete'),
              onPressed: () {
                provider.deleteProject(id);
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
