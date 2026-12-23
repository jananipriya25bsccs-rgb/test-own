import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/story.dart';
import '../models/user.dart';
import '../models/writer_badge.dart';
import '../navigation/app_routes.dart';
import '../state/app_state.dart';
import '../themes/app_theme.dart';
import '../widgets/avatar_badge.dart';
import '../widgets/empty_state_card.dart';
import '../widgets/stat_pill.dart';
import '../widgets/story_card.dart';

/// Main TinyAuthors dashboard with greeting, stats, badges, continue-draft
/// banner, quick actions, teacher feedback alert, and recent stories.
class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({
    super.key,
    required this.onOpenPromptsTab,
    required this.onOpenLibraryTab,
    required this.onOpenTeacherTab,
    required this.onStartWriting,
  });

  final VoidCallback onOpenPromptsTab;
  final VoidCallback onOpenLibraryTab;
  final VoidCallback onOpenTeacherTab;
  final VoidCallback onStartWriting;

  IconData _badgeIcon(String iconName) {
    switch (iconName) {
      case 'auto_stories':
        return Icons.auto_stories_rounded;
      case 'auto_awesome':
        return Icons.auto_awesome_rounded;
      case 'edit_note':
        return Icons.edit_note_rounded;
      case 'star':
        return Icons.star_rounded;
      default:
        return Icons.emoji_events_rounded;
    }
  }

  void _openProfile(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.profileSettings);
  }

  void _toggleQuickTheme(BuildContext context, AppState appState) {
    final isCurrentlyDark = Theme.of(context).brightness == Brightness.dark;
    appState.setThemePreference(
      isCurrentlyDark ? AppThemePreference.light : AppThemePreference.dark,
    );
  }

  void _showStoryComingSoon(BuildContext context, Story story) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Opening "${story.title}" in the Story Editor arrives in Milestone M3!',
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final user = appState.user;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final tiny = context.tinyColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final draft = appState.latestDraft;
    final reviewedStory = appState.latestTeacherReviewStory;
    final recentStories = appState.recentStories;
    final badges = appState.badges;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 96),
        children: <Widget>[
          // Header greeting + avatar + quick theme toggle + settings
          Row(
            children: <Widget>[
              AvatarBadge(
                avatarId: user.avatarId,
                size: 52,
                showBorder: true,
                onTap: () => _openProfile(context),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Hi, ${user.name}!',
                      style: textTheme.headlineSmall,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      'Ready to write something magical today?',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => _toggleQuickTheme(context, appState),
                tooltip: isDark
                    ? 'Switch to Storybook Day (Light)'
                    : 'Switch to Bedtime Cozy (Dark)',
                icon: Icon(
                  isDark ? Icons.wb_sunny_rounded : Icons.dark_mode_rounded,
                  color: isDark ? tiny.starGold : colorScheme.tertiary,
                ),
              ),
              IconButton(
                onPressed: () => _openProfile(context),
                tooltip: 'Profile & Settings',
                icon: const Icon(Icons.settings_rounded),
              ),
            ],
          ),

          if (appState.lastNotice != null) ...<Widget>[
            const SizedBox(height: 16),
            Card(
              color: colorScheme.secondaryContainer,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Row(
                  children: <Widget>[
                    Icon(
                      Icons.info_outline_rounded,
                      color: colorScheme.onSecondaryContainer,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        appState.lastNotice!,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: appState.clearNotice,
                      tooltip: 'Dismiss message',
                      icon: Icon(
                        Icons.close_rounded,
                        color: colorScheme.onSecondaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],

          const SizedBox(height: 20),

          // Continue-draft hero banner
          _ContinueDraftBanner(
            draft: draft,
            onPressed: draft == null
                ? onStartWriting
                : () => _showStoryComingSoon(context, draft),
          ),

          const SizedBox(height: 16),

          // Quick actions
          Row(
            children: <Widget>[
              Expanded(
                child: FilledButton.icon(
                  onPressed: onStartWriting,
                  icon: const Icon(Icons.edit_rounded),
                  label: const Text('New Story'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onOpenPromptsTab,
                  icon: const Icon(Icons.auto_awesome_rounded),
                  label: const Text('Prompts'),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Writer stats
          Text('Your Writing Stats', style: textTheme.titleLarge),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 680 ? 4 : 2;
              const spacing = 12.0;
              final itemWidth =
                  (constraints.maxWidth - spacing * (columns - 1)) / columns;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: <Widget>[
                  SizedBox(
                    width: itemWidth,
                    child: StatPill(
                      icon: Icons.menu_book_rounded,
                      label: 'Stories',
                      value: '${appState.totalStoriesWritten}',
                      accentColor: colorScheme.primary,
                    ),
                  ),
                  SizedBox(
                    width: itemWidth,
                    child: StatPill(
                      icon: Icons.short_text_rounded,
                      label: 'Words',
                      value: '${appState.totalWordsWritten}',
                      accentColor: colorScheme.secondary,
                    ),
                  ),
                  SizedBox(
                    width: itemWidth,
                    child: StatPill(
                      icon: Icons.auto_awesome_rounded,
                      label: 'Power Words',
                      value: '${appState.totalPowerWordsUsed}',
                      accentColor: colorScheme.tertiary,
                    ),
                  ),
                  SizedBox(
                    width: itemWidth,
                    child: StatPill(
                      icon: Icons.emoji_events_rounded,
                      label: 'Badges',
                      value:
                          '${appState.unlockedBadgeCount}/${badges.length}',
                      accentColor: tiny.success,
                    ),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 24),

          // Badges row
          Row(
            children: <Widget>[
              Expanded(
                child: Text('Writer Badges', style: textTheme.titleLarge),
              ),
              TextButton(
                onPressed: () => _openProfile(context),
                child: const Text('See all'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 112,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: badges.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final badge = badges[index];
                return _BadgeTile(
                  badge: badge,
                  icon: _badgeIcon(badge.iconName),
                  onTap: () => _openProfile(context),
                );
              },
            ),
          ),

          // Teacher feedback alert card
          if (reviewedStory != null && reviewedStory.teacherReview != null) ...<Widget>[
            const SizedBox(height: 24),
            Text('Teacher Feedback', style: textTheme.titleLarge),
            const SizedBox(height: 12),
            _TeacherFeedbackCard(
              story: reviewedStory,
              onTap: onOpenTeacherTab,
            ),
          ],

          const SizedBox(height: 24),

          // Recent stories
          Row(
            children: <Widget>[
              Expanded(
                child: Text('Recent Stories', style: textTheme.titleLarge),
              ),
              TextButton(
                onPressed: onOpenLibraryTab,
                child: const Text('My Books'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (recentStories.isEmpty)
            EmptyStateCard(
              icon: Icons.auto_stories_rounded,
              title: 'Your bookshelf is waiting!',
              message: 'Start a brand new story or pick a picture prompt.',
              actionLabel: 'Pick a Prompt',
              onAction: onOpenPromptsTab,
            )
          else
            ...recentStories.take(4).map(
                  (story) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: StoryCard(
                      story: story,
                      onTap: () => _showStoryComingSoon(context, story),
                      onToggleFavorite: () =>
                          appState.toggleStoryFavorite(story.id),
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}

class _ContinueDraftBanner extends StatelessWidget {
  const _ContinueDraftBanner({
    required this.draft,
    required this.onPressed,
  });

  final Story? draft;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final title = draft == null
        ? 'Start Your Next Big Story!'
        : 'Continue: ${draft!.title}';
    final subtitle = draft == null
        ? 'Pick a colourful picture prompt or write freely from imagination.'
        : '${draft!.pages.length} ${draft!.pages.length == 1 ? 'page' : 'pages'} · ${draft!.totalWordCount} words so far';

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            colorScheme.primary,
            colorScheme.tertiary,
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: colorScheme.primary.withAlpha(65),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withAlpha(56),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          draft == null ? 'Creative Spark' : 'Active Draft',
                          style: textTheme.labelMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        title,
                        style: textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        subtitle,
                        style: textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withAlpha(235),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(52),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(
                    draft == null
                        ? Icons.create_rounded
                        : Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BadgeTile extends StatelessWidget {
  const _BadgeTile({
    required this.badge,
    required this.icon,
    required this.onTap,
  });

  final WriterBadge badge;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final tiny = context.tinyColors;
    final accent =
        badge.isUnlocked ? tiny.starGold : colorScheme.onSurfaceVariant;

    return SizedBox(
      width: 142,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: badge.isUnlocked
                            ? tiny.starGold.withAlpha(52)
                            : colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: Icon(icon, size: 20, color: accent),
                    ),
                    const Spacer(),
                    Icon(
                      badge.isUnlocked
                          ? Icons.verified_rounded
                          : Icons.lock_outline_rounded,
                      size: 16,
                      color: badge.isUnlocked
                          ? tiny.success
                          : colorScheme.onSurfaceVariant,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  badge.title,
                  style: textTheme.labelLarge,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  badge.progressLabel,
                  style: textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TeacherFeedbackCard extends StatelessWidget {
  const _TeacherFeedbackCard({
    required this.story,
    required this.onTap,
  });

  final Story story;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final review = story.teacherReview!;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final tiny = context.tinyColors;

    return Card(
      color: colorScheme.tertiaryContainer.withAlpha(135),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: colorScheme.tertiary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.school_rounded,
                      color: colorScheme.onTertiary,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          '${review.teacherName} reviewed "${story.title}"',
                          style: textTheme.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Row(
                          children: List<Widget>.generate(
                            5,
                            (index) => Icon(
                              index < review.starRating
                                  ? Icons.star_rounded
                                  : Icons.star_outline_rounded,
                              size: 18,
                              color: tiny.starGold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                review.comment,
                style: textTheme.bodyMedium,
              ),
              if (review.stickers.isNotEmpty) ...<Widget>[
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: review.stickers
                      .map(
                        (sticker) => Chip(
                          label: Text(sticker),
                          backgroundColor: tiny.cardSurface,
                          visualDensity: VisualDensity.compact,
                        ),
                      )
                      .toList(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
