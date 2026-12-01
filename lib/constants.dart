import 'package:material_ui/material_ui.dart';

/// Name of the app, shown on the Home AppBar and by the operating system.
const String appName = 'Facebook';

// Profile details, used by the AppBar title and the Profile screen.
// Images can be an asset path or a network URL. If one is empty or fails to
// load, the profile shows the initials (avatar) or a grey box (cover).
const String profileName = 'Joseph Lontoc';
const String profileFollowers = '1.2K';
const String profileFollowing = '248';
const String profileAvatar =
    'https://api.dicebear.com/9.x/avataaars/png?seed=Joseph';
const String profileCover = 'https://picsum.photos/seed/profile_cover/800/400';

// Facebook color scheme.
const Color appPrimary = Color(0xFF0167F8); // blue
const Color appDark = Color(0xFF021452); // dark blue
const Color appLight = Color(0xFF74B7FB); // light blue
const Color appTextLight = Color(0xFFE0F0FD); // near-white blue
const Color appBackground = Color(0xFFF0F2F5); // page background (light grey)
const Color appSurface = Color(0xFFFFFFFF); // bars and cards
