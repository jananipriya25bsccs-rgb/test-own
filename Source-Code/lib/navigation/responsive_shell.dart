import 'package:flutter/material.dart';

import '../screens/home_dashboard_screen.dart';
import '../widgets/empty_state_card.dart';

/// Responsive Material 3 navigation shell:
/// - `< 840 px`: Bottom [NavigationBar] + rounded **Write** FAB
/// - `>= 840 px`: [NavigationRail] with centered responsive content width
class ResponsiveShell extends StatefulWidget {
  const ResponsiveShell({super.key});

  @override
  State<ResponsiveShell> createState() => _ResponsiveShellState();
}

class _ResponsiveShellState extends State<ResponsiveShell> {
  static const double _railBreakpoint = 840;
  int _selectedIndex = 0;

  void _selectTab(int index) {
    if (_selectedIndex == index) {
      return;
    }
    setState(() {
      _selectedIndex = index;
    });
  }

  void _showMilestoneNotice(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Widget _buildActiveScreen() {
    switch (_selectedIndex) {
      case 0:
        return HomeDashboardScreen(
          onOpenPromptsTab: () => _selectTab(1),
          onOpenLibraryTab: () => _selectTab(2),
          onOpenTeacherTab: () => _selectTab(3),
          onStartWriting: () => _showMilestoneNotice(
            'The multi-page Story Editor arrives in Milestone M3!',
          ),
        );
      case 1:
        return _MilestonePlaceholderView(
          icon: Icons.collections_rounded,
          title: 'Picture Prompts',
          message:
              'The illustrated Picture Prompts gallery with category filters and "Surprise Me!" arrives in Milestone M2.',
          actionLabel: 'Back to Home',
          onAction: () => _selectTab(0),
        );
      case 2:
        return _MilestonePlaceholderView(
          icon: Icons.auto_stories_rounded,
          title: 'My Books',
          message:
              'Your searchable story library and illustrated E-Book flipbook reader arrive in Milestone M5.',
          actionLabel: 'Back to Home',
          onAction: () => _selectTab(0),
        );
      case 3:
      default:
        return _MilestonePlaceholderView(
          icon: Icons.school_rounded,
          title: 'Teacher Corner',
          message:
              'The kid-safe Teacher Review Corner with rubric scores and stickers arrives in Milestone M6.',
          actionLabel: 'Back to Home',
          onAction: () => _selectTab(0),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final useRail = MediaQuery.sizeOf(context).width >= _railBreakpoint;

    final writeFab = FloatingActionButton.extended(
      onPressed: () => _showMilestoneNotice(
        'The multi-page Story Editor arrives in Milestone M3!',
      ),
      icon: const Icon(Icons.edit_rounded),
      label: const Text('Write'),
    );

    if (useRail) {
      return Scaffold(
        body: Row(
          children: <Widget>[
            NavigationRail(
              selectedIndex: _selectedIndex,
              onDestinationSelected: _selectTab,
              labelType: NavigationRailLabelType.all,
              leading: Padding(
                padding: const EdgeInsets.only(top: 12, bottom: 16),
                child: Column(
                  children: <Widget>[
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: colorScheme.primary,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        Icons.auto_stories_rounded,
                        color: colorScheme.onPrimary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    FloatingActionButton(
                      onPressed: () => _showMilestoneNotice(
                        'The multi-page Story Editor arrives in Milestone M3!',
                      ),
                      tooltip: 'Write a Story',
                      child: const Icon(Icons.edit_rounded),
                    ),
                  ],
                ),
              ),
              destinations: const <NavigationRailDestination>[
                NavigationRailDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home_rounded),
                  label: Text('Home'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.collections_outlined),
                  selectedIcon: Icon(Icons.collections_rounded),
                  label: Text('Prompts'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.auto_stories_outlined),
                  selectedIcon: Icon(Icons.auto_stories_rounded),
                  label: Text('My Books'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.school_outlined),
                  selectedIcon: Icon(Icons.school_rounded),
                  label: Text('Teacher'),
                ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 960),
                  child: _buildActiveScreen(),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      body: _buildActiveScreen(),
      floatingActionButton: writeFab,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _selectTab,
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.collections_outlined),
            selectedIcon: Icon(Icons.collections_rounded),
            label: 'Prompts',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_stories_outlined),
            selectedIcon: Icon(Icons.auto_stories_rounded),
            label: 'My Books',
          ),
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.school_rounded),
            label: 'Teacher',
          ),
        ],
      ),
    );
  }
}

class _MilestonePlaceholderView extends StatelessWidget {
  const _MilestonePlaceholderView({
    required this.icon,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: EmptyStateCard(
              icon: icon,
              title: title,
              message: message,
              actionLabel: actionLabel,
              onAction: onAction,
            ),
          ),
        ),
      ),
    );
  }
}
