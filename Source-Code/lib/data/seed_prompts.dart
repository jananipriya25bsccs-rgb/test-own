import '../models/picture_prompt.dart';

/// Eight original, child-friendly picture prompt seeds for offline exploration.
List<PicturePrompt> buildSeedPrompts() {
  return const <PicturePrompt>[
    PicturePrompt(
      id: 'prompt-forest-castle',
      title: 'The Whispering Forest Castle',
      category: 'Magic',
      ageGroup: '6-8',
      illustrationId: 'forest_castle',
      starterSentence:
          'Deep between the glowing pine trees stood a tiny stone castle with a door no taller than my knee.',
      guidingQuestions: <String>[
        'Who knocked on the little castle door?',
        'What secret treasure sparkles inside?',
        'How does your hero solve the forest puzzle?',
      ],
      recommendedWordIds: <String>['sparkling', 'brave', 'whispered'],
      accentColorHex: '#7C5CFC',
    ),
    PicturePrompt(
      id: 'prompt-space-picnic',
      title: 'Picnic on the Purple Moon',
      category: 'Space',
      ageGroup: '6-9',
      illustrationId: 'space_picnic',
      starterSentence:
          'As soon as we opened our lunchbox on the purple moon, our sandwiches floated right up toward the stars!',
      guidingQuestions: <String>[
        'What friendly alien smells your snacks?',
        'How do you catch the floating picnic blanket?',
        'What new moon game do you invent together?',
      ],
      recommendedWordIds: <String>['floating', 'giggled', 'shimmering'],
      accentColorHex: '#4F9DFB',
    ),
    PicturePrompt(
      id: 'prompt-ocean-turtle',
      title: 'The Lantern Sea Turtle',
      category: 'Animals',
      ageGroup: '5-8',
      illustrationId: 'ocean_turtle',
      starterSentence:
          'A giant sea turtle carrying a glowing shell lantern swam past our coral window and waved one flipper.',
      guidingQuestions: <String>[
        'Where is the lantern turtle leading you?',
        'What sea creatures join the parade?',
        'What kind wish do you make at the reef?',
      ],
      recommendedWordIds: <String>['gentle', 'splashed', 'luminous'],
      accentColorHex: '#2BB6B4',
    ),
    PicturePrompt(
      id: 'prompt-treehouse-rain',
      title: 'Rainy Day Treehouse Club',
      category: 'Friendship',
      ageGroup: '5-7',
      illustrationId: 'treehouse_club',
      starterSentence:
          'When warm raindrops tapped the treehouse roof, my best friend rolled out a secret treasure map.',
      guidingQuestions: <String>[
        'What snack do you share while listening to the rain?',
        'Where does the map mark the red X?',
        'How do you cheer each other up when a clue gets tricky?',
      ],
      recommendedWordIds: <String>['cozy', 'pattered', 'excited'],
      accentColorHex: '#3CC17E',
    ),
    PicturePrompt(
      id: 'prompt-dragon-bakery',
      title: 'The Sleepy Dragon Bakery',
      category: 'Magic',
      ageGroup: '7-10',
      illustrationId: 'dragon_bakery',
      starterSentence:
          'Every morning at sunrise, a tiny peach dragon toasted cinnamon buns with one polite puff of fire.',
      guidingQuestions: <String>[
        'What happens when the dragon catches the hiccups?',
        'Which magical topping makes people laugh?',
        'Who wins the village bake-off?',
      ],
      recommendedWordIds: <String>['crunchy', 'whooshed', 'delightful'],
      accentColorHex: '#FF8A3D',
    ),
    PicturePrompt(
      id: 'prompt-cloud-train',
      title: 'The Midnight Cloud Train',
      category: 'Adventure',
      ageGroup: '7-10',
      illustrationId: 'cloud_train',
      starterSentence:
          'A brass whistle echoed over my rooftop, and a golden train glided gently down a track of silver clouds.',
      guidingQuestions: <String>[
        'What ticket do you hand the sleepy owl conductor?',
        'Which dream station do you stop at first?',
        'What souvenir fits inside your pajama pocket?',
      ],
      recommendedWordIds: <String>['zoomed', 'velvety', 'curious'],
      accentColorHex: '#E86FB0',
    ),
    PicturePrompt(
      id: 'prompt-garden-band',
      title: 'The Backyard Bug Band',
      category: 'Animals',
      ageGroup: '5-7',
      illustrationId: 'garden_band',
      starterSentence:
          'Under the big sunflower leaf, three ladybugs tuned acorn drums for the biggest garden concert ever.',
      guidingQuestions: <String>[
        'Which instrument does the bumblebee play?',
        'What happens when a sudden breeze blows the stage?',
        'Who claps the loudest at the end?',
      ],
      recommendedWordIds: <String>['cheerful', 'buzzed', 'tiny'],
      accentColorHex: '#FFC145',
    ),
    PicturePrompt(
      id: 'prompt-snow-robot',
      title: 'The Button-Nose Snow Robot',
      category: 'Adventure',
      ageGroup: '6-9',
      illustrationId: 'snow_robot',
      starterSentence:
          'After the first snowfall, our shiny red snow robot blinked twice and asked for hot cocoa.',
      guidingQuestions: <String>[
        'What funny invention does the snow robot build?',
        'Where do you hide it before the afternoon sun warms up?',
        'What promise do you make for next winter?',
      ],
      recommendedWordIds: <String>['frosty', 'clanked', 'proud'],
      accentColorHex: '#FF6B7A',
    ),
  ];
}
