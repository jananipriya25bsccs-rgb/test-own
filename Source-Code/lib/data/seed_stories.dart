import '../models/family_reaction.dart';
import '../models/story.dart';
import '../models/story_page.dart';
import '../models/teacher_review.dart';

/// Pre-seeded sample stories so the app is immediately explorable offline:
/// 1 completed and teacher-reviewed story + 1 active draft.
List<Story> buildSeedStories({
  required String userId,
  required String authorName,
}) {
  final now = DateTime.now();

  return <Story>[
    Story(
      id: 'seed-story-dragon-bakery',
      userId: userId,
      title: 'Pip the Dragon Baker',
      authorName: authorName,
      promptId: 'prompt-dragon-bakery',
      coverIllustrationId: 'dragon_bakery',
      coverColorHex: '#FF8A3D',
      status: StoryStatus.reviewed,
      isFavorite: true,
      usedPowerWords: const <String>[
        'cozy',
        'whooshed',
        'sparkling',
        'delightful',
        'giggled',
      ],
      pages: const <StoryPage>[
        StoryPage(
          id: 'seed-p1',
          pageNumber: 1,
          illustrationId: 'dragon_bakery',
          caption: 'Sunrise at the cozy bakery',
          text:
              'Every morning at sunrise, Pip the peach dragon opened his cozy bakery on Maple Lane. He toasted cinnamon buns with one polite little puff of golden fire.',
        ),
        StoryPage(
          id: 'seed-p2',
          pageNumber: 2,
          illustrationId: 'forest_castle',
          caption: 'The hiccup surprise',
          text:
              'One Tuesday, Pip sneezed pepper and caught the hiccups! Warm frosting whooshed into the air and landed like sparkling snow across the village square.',
        ),
        StoryPage(
          id: 'seed-p3',
          pageNumber: 3,
          illustrationId: 'garden_band',
          caption: 'The happiest party ever',
          text:
              'Instead of being grumpy, everyone giggled and tasted the delightful sugar flakes. Pip won a shiny star ribbon for the sweetest parade ever!',
        ),
      ],
      familyReactions: <FamilyReaction>[
        FamilyReaction(
          id: 'seed-react-1',
          fromName: 'Mom',
          sticker: ReactionSticker.heart,
          note: 'I want to visit Pip’s bakery for breakfast!',
          createdAt: now.subtract(const Duration(days: 2)),
        ),
        FamilyReaction(
          id: 'seed-react-2',
          fromName: 'Grandpa',
          sticker: ReactionSticker.trophy,
          note: 'Best hiccup frosting ending ever!',
          createdAt: now.subtract(const Duration(days: 1)),
        ),
      ],
      teacherReview: TeacherReview(
        teacherName: 'Ms. Rivera',
        starRating: 5,
        creativityScore: 5,
        vocabularyScore: 5,
        spellingScore: 4,
        flowScore: 5,
        stickers: const <String>['Super Imagination', 'Word Wizard'],
        comment:
            'What a warm and funny story! Your power words like "whooshed" and "delightful" made every page come alive.',
        nextChallenge: 'Try adding a talking animal customer in your next tale!',
        reviewedAt: now.subtract(const Duration(hours: 18)),
      ),
      createdAt: now.subtract(const Duration(days: 4)),
      updatedAt: now.subtract(const Duration(hours: 18)),
    ),
    Story(
      id: 'seed-story-purple-moon',
      userId: userId,
      title: 'Picnic on the Purple Moon',
      authorName: authorName,
      promptId: 'prompt-space-picnic',
      coverIllustrationId: 'space_picnic',
      coverColorHex: '#4F9DFB',
      status: StoryStatus.draft,
      isFavorite: false,
      usedPowerWords: const <String>['floating', 'shimmering'],
      pages: const <StoryPage>[
        StoryPage(
          id: 'seed-d1',
          pageNumber: 1,
          illustrationId: 'space_picnic',
          caption: 'Up, up go the sandwiches!',
          text:
              'As soon as we opened our lunchbox on the purple moon, our jam sandwiches went floating right up toward the shimmering stars! We laughed and chased them in slow, bouncy moon jumps.',
        ),
      ],
      familyReactions: const <FamilyReaction>[],
      createdAt: now.subtract(const Duration(days: 1)),
      updatedAt: now.subtract(const Duration(hours: 3)),
    ),
  ];
}
