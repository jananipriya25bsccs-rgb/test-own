import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/user.dart';
import '../state/app_state.dart';
import '../themes/app_theme.dart';
import '../widgets/avatar_badge.dart';
import 'welcome_screen.dart';

/// Opened from the Home header to edit the [User] profile, switch theme mode,
/// inspect writing badges, and manage local sample data.
class ProfileSettingsScreen extends StatefulWidget {
  const ProfileSettingsScreen({super.key});

  @override
  State<ProfileSettingsScreen> createState() => _ProfileSettingsScreenState();
}

class _ProfileSettingsScreenState extends State<ProfileSettingsScreen> {
  late final TextEditingController _nameController;
  late String _selectedAvatarId;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final user = context.read<AppState>().user;
    _nameController = TextEditingController(text: user.name);
    _selectedAvatarId = user.avatarId;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    setState(() {
      _isSaving = true;
    });
    await context.read<AppState>().updateProfile(
          name: _nameController.text,
          avatarId: _selectedAvatarId,
        );
    if (!mounted) {
      return;
    }
    setState(() {
      _isSaving = false;
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Profile saved on this device!')),
      );
  }

  Future<void> _confirmRestoreSamples() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Restore Sample Stories?'),
          content: const Text(
            'This replaces your current story list with the two original TinyAuthors sample stories.',
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Restore'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) {
      return;
    }

    await context.read<AppState>().restoreSampleStories();
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Sample stories restored!')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final tiny = context.tinyColors;
    final badges = appState.badges;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile & Settings'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            children: <Widget>[
              // Author profile editor
              Text('Author Profile', style: textTheme.titleLarge),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Nickname',
                        style: textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _nameController,
                        textCapitalization: TextCapitalization.words,
                        maxLength: 24,
                        decoration: const InputDecoration(
                          hintText: 'Young Author',
                          prefixIcon: Icon(Icons.person_rounded),
                          counterText: '',
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Avatar',
                        style: textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: kAuthorAvatars.map((avatar) {
                          return AvatarBadge(
                            avatarId: avatar.id,
                            size: 52,
                            isSelected: avatar.id == _selectedAvatarId,
                            showBorder: true,
                            onTap: () {
                              setState(() {
                                _selectedAvatarId = avatar.id;
                              });
                            },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 18),
                      Align(
                        alignment: Alignment.centerRight,
                        child: FilledButton.icon(
                          onPressed: _isSaving ? null : _saveProfile,
                          icon: const Icon(Icons.save_rounded),
                          label: const Text('Save Profile'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Theme mode switcher
              Text('Reading Theme', style: textTheme.titleLarge),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Choose Storybook Day (Light), Bedtime Cozy (Dark), or match your device.',
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: SegmentedButton<AppThemePreference>(
                          segments: const <ButtonSegment<AppThemePreference>>[
                            ButtonSegment<AppThemePreference>(
                              value: AppThemePreference.light,
                              label: Text('Light'),
                              icon: Icon(Icons.wb_sunny_rounded),
                            ),
                            ButtonSegment<AppThemePreference>(
                              value: AppThemePreference.dark,
                              label: Text('Dark'),
                              icon: Icon(Icons.dark_mode_rounded),
                            ),
                            ButtonSegment<AppThemePreference>(
                              value: AppThemePreference.system,
                              label: Text('System'),
                              icon: Icon(Icons.brightness_auto_rounded),
                            ),
                          ],
                          selected: <AppThemePreference>{appState.user.themeMode},
                          onSelectionChanged: (selection) {
                            if (selection.isNotEmpty) {
                              appState.setThemePreference(selection.first);
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Writing badges
              Text(
                'Writing Badges (${appState.unlockedBadgeCount}/${badges.length})',
                style: textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              Card(
                child: Column(
                  children: <Widget>[
                    for (var i = 0; i < badges.length; i++) ...<Widget>[
                      ListTile(
                        leading: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: badges[i].isUnlocked
                                ? tiny.starGold.withAlpha(55)
                                : colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            badges[i].isUnlocked
                                ? Icons.emoji_events_rounded
                                : Icons.lock_outline_rounded,
                            color: badges[i].isUnlocked
                                ? tiny.starGold
                                : colorScheme.onSurfaceVariant,
                          ),
                        ),
                        title: Text(
                          badges[i].title,
                          style: textTheme.titleMedium,
                        ),
                        subtitle: Text(badges[i].description),
                        trailing: Text(
                          badges[i].isUnlocked
                              ? 'Earned!'
                              : badges[i].progressLabel,
                          style: textTheme.labelMedium?.copyWith(
                            color: badges[i].isUnlocked
                                ? tiny.success
                                : colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      if (i < badges.length - 1) const Divider(height: 1),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Sample data & onboarding replay
              Text('Local Data', style: textTheme.titleLarge),
              const SizedBox(height: 12),
              Card(
                child: Column(
                  children: <Widget>[
                    ListTile(
                      leading: const Icon(Icons.restore_rounded),
                      title: const Text('Restore Sample Stories'),
                      subtitle: const Text(
                        'Reset stories to the 2 original offline demo tales.',
                      ),
                      onTap: _confirmRestoreSamples,
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.waving_hand_rounded),
                      title: const Text('Replay Welcome Screen'),
                      subtitle: const Text(
                        'Revisit the playful TinyAuthors introduction.',
                      ),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const WelcomeScreen(isReplay: true),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
