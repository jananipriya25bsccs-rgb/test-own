import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/app_state.dart';
import '../widgets/avatar_badge.dart';

/// Playful first-time onboarding screen where a child picks an author nickname
/// and avatar. Completely offline-first and skippable — no login required.
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key, this.isReplay = false});

  /// When `true`, saving or skipping pops back to the caller screen.
  final bool isReplay;

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  late final TextEditingController _nameController;
  late String _selectedAvatarId;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final user = context.read<AppState>().user;
    _nameController = TextEditingController(
      text: user.name == 'Young Author' ? '' : user.name,
    );
    _selectedAvatarId = user.avatarId;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _finish({required bool skip}) async {
    if (_isSaving) {
      return;
    }
    setState(() {
      _isSaving = true;
    });

    final appState = context.read<AppState>();
    await appState.completeWelcome(
      authorName: skip ? null : _nameController.text,
      avatarId: skip ? null : _selectedAvatarId,
    );

    if (!mounted) {
      return;
    }

    if (widget.isReplay) {
      Navigator.of(context).pop();
    } else {
      setState(() {
        _isSaving = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: _isSaving ? null : () => _finish(skip: true),
                      child: const Text('Skip for now'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: <Color>[
                            colorScheme.primary,
                            colorScheme.tertiary,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                            color: colorScheme.primary.withAlpha(75),
                            blurRadius: 18,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.auto_stories_rounded,
                        size: 50,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  Text(
                    'Welcome to TinyAuthors!',
                    style: textTheme.displaySmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Create colourful stories, discover sparkling words, and turn your ideas into your very own e-books.',
                    style: textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 28),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'What is your author name?',
                            style: textTheme.titleMedium,
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _nameController,
                            textInputAction: TextInputAction.done,
                            textCapitalization: TextCapitalization.words,
                            maxLength: 24,
                            decoration: const InputDecoration(
                              hintText: 'e.g., Maya or Captain Leo',
                              prefixIcon: Icon(Icons.badge_rounded),
                              counterText: '',
                            ),
                          ),
                          const SizedBox(height: 22),
                          Text(
                            'Pick your writing buddy',
                            style: textTheme.titleMedium,
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            alignment: WrapAlignment.center,
                            children: kAuthorAvatars.map((avatar) {
                              final isSelected =
                                  avatar.id == _selectedAvatarId;
                              return SizedBox(
                                width: 78,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: <Widget>[
                                    AvatarBadge(
                                      avatarId: avatar.id,
                                      size: 56,
                                      isSelected: isSelected,
                                      showBorder: true,
                                      onTap: () {
                                        setState(() {
                                          _selectedAvatarId = avatar.id;
                                        });
                                      },
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      avatar.label.split(' ').last,
                                      style: textTheme.labelMedium?.copyWith(
                                        fontWeight: isSelected
                                            ? FontWeight.w800
                                            : FontWeight.w500,
                                        color: isSelected
                                            ? colorScheme.primary
                                            : colorScheme.onSurfaceVariant,
                                      ),
                                      textAlign: TextAlign.center,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: _isSaving ? null : () => _finish(skip: false),
                    icon: const Icon(Icons.rocket_launch_rounded),
                    label: Text(
                      widget.isReplay ? 'Save & Return' : 'Start My Adventure',
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Icon(
                        Icons.offline_pin_rounded,
                        size: 18,
                        color: colorScheme.secondary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Saved safely on this device · No account needed',
                        style: textTheme.labelMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
