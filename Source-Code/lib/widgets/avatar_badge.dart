import 'package:flutter/material.dart';

/// Metadata for a kid-friendly selectable author avatar.
class AuthorAvatarOption {
  const AuthorAvatarOption({
    required this.id,
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
  });

  final String id;
  final String label;
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;
}

/// Offline vector-icon avatars so profiles never depend on external images.
const List<AuthorAvatarOption> kAuthorAvatars = <AuthorAvatarOption>[
  AuthorAvatarOption(
    id: 'fox',
    label: 'Sunny Fox',
    icon: Icons.pets_rounded,
    backgroundColor: Color(0xFFFFE1C8),
    iconColor: Color(0xFFC9550A),
  ),
  AuthorAvatarOption(
    id: 'owl',
    label: 'Wise Owl',
    icon: Icons.auto_stories_rounded,
    backgroundColor: Color(0xFFE7E0FF),
    iconColor: Color(0xFF5637D1),
  ),
  AuthorAvatarOption(
    id: 'rocket',
    label: 'Star Pilot',
    icon: Icons.rocket_launch_rounded,
    backgroundColor: Color(0xFFD9ECFF),
    iconColor: Color(0xFF1F66C2),
  ),
  AuthorAvatarOption(
    id: 'turtle',
    label: 'Reef Explorer',
    icon: Icons.water_rounded,
    backgroundColor: Color(0xFFCDF3F2),
    iconColor: Color(0xFF127C7A),
  ),
  AuthorAvatarOption(
    id: 'butterfly',
    label: 'Garden Dreamer',
    icon: Icons.local_florist_rounded,
    backgroundColor: Color(0xFFFFE2EE),
    iconColor: Color(0xFFC23876),
  ),
  AuthorAvatarOption(
    id: 'star',
    label: 'Comet Spark',
    icon: Icons.auto_awesome_rounded,
    backgroundColor: Color(0xFFFFF2C6),
    iconColor: Color(0xFFB37900),
  ),
];

AuthorAvatarOption resolveAuthorAvatar(String avatarId) {
  return kAuthorAvatars.firstWhere(
    (option) => option.id == avatarId,
    orElse: () => kAuthorAvatars.first,
  );
}

/// Circular playful badge displaying the child's chosen author avatar.
class AvatarBadge extends StatelessWidget {
  const AvatarBadge({
    super.key,
    required this.avatarId,
    this.size = 48,
    this.isSelected = false,
    this.showBorder = false,
    this.onTap,
  });

  final String avatarId;
  final double size;
  final bool isSelected;
  final bool showBorder;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final option = resolveAuthorAvatar(avatarId);
    final colorScheme = Theme.of(context).colorScheme;

    final borderColor = isSelected
        ? colorScheme.primary
        : showBorder
            ? colorScheme.outline
            : Colors.transparent;

    final badge = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: option.backgroundColor,
        shape: BoxShape.circle,
        border: Border.all(
          color: borderColor,
          width: isSelected ? 3 : 1.5,
        ),
        boxShadow: isSelected
            ? <BoxShadow>[
                BoxShadow(
                  color: colorScheme.primary.withAlpha(65),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Center(
        child: Icon(
          option.icon,
          size: size * 0.52,
          color: option.iconColor,
        ),
      ),
    );

    if (onTap == null) {
      return Semantics(
        label: option.label,
        child: badge,
      );
    }

    return Semantics(
      button: true,
      selected: isSelected,
      label: option.label,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Padding(
          padding: const EdgeInsets.all(2),
          child: badge,
        ),
      ),
    );
  }
}
