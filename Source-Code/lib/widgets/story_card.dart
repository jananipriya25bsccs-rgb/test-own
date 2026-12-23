import 'package:flutter/material.dart';

import '../models/story.dart';
import '../themes/app_colors.dart';
import '../themes/app_theme.dart';

/// Child-friendly card previewing a saved [Story] on the dashboard.
class StoryCard extends StatelessWidget {
  const StoryCard({
    super.key,
    required this.story,
    required this.onTap,
    required this.onToggleFavorite,
  });

  final Story story;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;

  IconData _coverIconFor(String illustrationId) {
    switch (illustrationId) {
      case 'dragon_bakery':
        return Icons.bakery_dining_rounded;
      case 'space_picnic':
        return Icons.rocket_launch_rounded;
      case 'ocean_turtle':
        return Icons.water_rounded;
      case 'treehouse_club':
        return Icons.park_rounded;
      case 'cloud_train':
        return Icons.train_rounded;
      case 'garden_band':
        return Icons.music_note_rounded;
      case 'snow_robot':
        return Icons.ac_unit_rounded;
      default:
        return Icons.menu_book_rounded;
    }
  }

  Color _statusColor(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final tiny = context.tinyColors;
    switch (story.status) {
      case StoryStatus.draft:
        return scheme.primary;
      case StoryStatus.completed:
        return scheme.secondary;
      case StoryStatus.submitted:
        return scheme.tertiary;
      case StoryStatus.reviewed:
        return tiny.success;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final tiny = context.tinyColors;
    final coverColor = AppColors.fromHex(story.coverColorHex);
    final statusColor = _statusColor(context);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // Colorful storybook cover placeholder (M2 adds full vector scenes)
              Container(
                width: 72,
                height: 88,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: <Color>[
                      coverColor,
                      coverColor.withAlpha(190),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: coverColor.withAlpha(70),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Icon(
                      _coverIconFor(story.coverIllustrationId),
                      size: 32,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(60),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${story.pages.length}p',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            story.title,
                            style: textTheme.titleMedium,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        IconButton(
                          onPressed: onToggleFavorite,
                          tooltip: story.isFavorite
                              ? 'Remove favourite'
                              : 'Mark as favourite',
                          visualDensity: VisualDensity.compact,
                          constraints: const BoxConstraints(
                            minWidth: 40,
                            minHeight: 40,
                          ),
                          icon: Icon(
                            story.isFavorite
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            color: story.isFavorite
                                ? tiny.highlight
                                : colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      story.previewText,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: <Widget>[
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: statusColor.withAlpha(36),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            story.status.label,
                            style: textTheme.labelMedium?.copyWith(
                              color: statusColor,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        Text(
                          '${story.totalWordCount} words',
                          style: textTheme.labelMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                        if (story.teacherReview != null)
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Icon(
                                Icons.star_rounded,
                                size: 17,
                                color: tiny.starGold,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                '${story.teacherReview!.starRating}/5',
                                style: textTheme.labelMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                      ],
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
