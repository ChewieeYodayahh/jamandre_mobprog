import 'package:material_ui/material_ui.dart';

const String appName = 'Duskbook';

// Profile (Enhancements 1 & 2)
const String profileName = 'Carlos David Jamandre';
const String profileAvatar =
    'https://api.dicebear.com/9.x/avataaars/png?seed=Carlos';
const String profileCover = 'https://picsum.photos/seed/duskbook_cover/800/400';
const String numOfFollowers = '1.2K';
const String numOfFollowing = '348';

const Color fbPrimary = Color(0xFF26415E);
const Color fbSecondary = Color(0xFFC48CB3);
const Color fbDarkPrimary = Color(0xFF0D1E4C);
const Color fbLightPrimary = Color(0xFF83A6CE);
const Color fbTextColorWhite = Color(0xFFE5C9D7);

/// Asset or network image from a path; null when the path is empty so the
/// caller can show its fallback.
ImageProvider? imageFrom(String? path) {
  if (path == null || path.trim().isEmpty) return null;
  return path.startsWith('http') ? NetworkImage(path) : AssetImage(path);
}
