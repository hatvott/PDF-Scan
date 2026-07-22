# Design Tokens & Visual System

## Brand Colors

```dart
// lib/core/theme/tokens.dart
class AppColors {
  // Primary teal brand
  static const primary        = Color(0xFF147D64);
  static const primaryDark    = Color(0xFF0F6B55);
  static const primaryLight   = Color(0xFF1FA882);
  static const primarySurface = Color(0xFFE8F5F0);   // teal-tinted surface
  static const primaryDeep    = Color(0xFF092E22);   // teal near-black (pill/nav bg)

  // Neutral
  static const bg             = Color(0xFFEFF4F2);   // teal-tinted app background
  static const surface        = Color(0xFFFFFFFF);
  static const fg             = Color(0xFF0D1F1A);   // teal-tinted near-black text
  static const muted          = Color(0xFF4B7A6F);
  static const border         = Color(0xFFD4E4DE);

  // Status
  static const success        = Color(0xFF30D158);   // iOS green
  static const warning        = Color(0xFFFFB800);   // amber (points low warning)
  static const error          = Color(0xFFFF3B30);

  // Points system
  static const pointsBg       = Color(0xFFE8F5F0);
  static const pointsText     = Color(0xFF0D5C46);

  // Android M3 tonal containers
  static const m3PrimaryContainer  = Color(0xFFB7EDD8);  // light teal container
  static const m3OnPrimaryContainer = Color(0xFF002114);
  static const m3SecondaryContainer = Color(0xFFE4EAE7);
  static const m3Surface           = Color(0xFFF0F5F2);

  // iOS specific
  static const iosBg          = Color(0xFFF2F2F7);   // systemGroupedBackground
  static const iosGlass       = Color(0xB8F0F5F2);   // glass card bg (72% opacity)
  static const iosSeparator   = Color(0x3C3C43);     // 0.3 opacity
}
```

---

## Typography

```dart
class AppTextStyles {
  // Display (large headings)
  // Android: Google Sans (use 'Roboto' as fallback until Google Sans is bundled)
  // iOS: SF Pro Display (system font)

  static TextStyle displayLarge(BuildContext context) => TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.8,
    color: AppColors.fg,
    fontFamily: Platform.isIOS ? '.SF Pro Display' : 'GoogleSans',
  );

  static TextStyle headlineMedium(BuildContext context) => TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    color: AppColors.fg,
  );

  static TextStyle titleLarge(BuildContext context) => TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    color: AppColors.fg,
  );

  static TextStyle bodyMedium(BuildContext context) => TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: AppColors.fg,
    height: 1.5,
  );

  static TextStyle labelSmall(BuildContext context) => TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.06,
    color: AppColors.muted,
  );

  static TextStyle mono(BuildContext context) => TextStyle(
    fontSize: 13,
    fontFamily: 'monospace',
    color: AppColors.fg,
  );
}
```

---

## Spacing & Radii

```dart
class AppSpacing {
  static const xs  = 4.0;
  static const sm  = 8.0;
  static const md  = 16.0;
  static const lg  = 24.0;
  static const xl  = 32.0;
  static const xxl = 48.0;

  // Horizontal page padding
  static const pagePadding = EdgeInsets.symmetric(horizontal: 20.0);
}

class AppRadius {
  static const sm   = BorderRadius.all(Radius.circular(8));
  static const md   = BorderRadius.all(Radius.circular(12));
  static const lg   = BorderRadius.all(Radius.circular(16));
  static const xl   = BorderRadius.all(Radius.circular(20));
  static const pill = BorderRadius.all(Radius.circular(100));

  // Platform-specific
  static BorderRadius card(BuildContext context) =>
    Platform.isIOS ? const BorderRadius.all(Radius.circular(13)) : AppRadius.lg;

  static BorderRadius button(BuildContext context) =>
    Platform.isIOS ? AppRadius.pill : AppRadius.md;
}
```

---

## Shadows

```dart
class AppShadows {
  // Card shadow — light, used on white surface cards
  static List<BoxShadow> card = [
    BoxShadow(
      color: Colors.black.withOpacity(0.06),
      blurRadius: 12,
      offset: const Offset(0, 2),
    ),
    BoxShadow(
      color: Colors.black.withOpacity(0.04),
      blurRadius: 4,
      offset: const Offset(0, 1),
    ),
  ];

  // FAB shadow — teal-tinted
  static List<BoxShadow> fab = [
    BoxShadow(
      color: AppColors.primary.withOpacity(0.35),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];

  // Dark camera toolbar
  static List<BoxShadow> toolbar = [
    BoxShadow(
      color: Colors.black.withOpacity(0.3),
      blurRadius: 20,
      spreadRadius: -4,
      offset: const Offset(0, -4),
    ),
  ];
}
```

---

## Android M3 ThemeData

```dart
// lib/core/theme/android_theme.dart
ThemeData androidTheme() => ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.primary,
    brightness: Brightness.light,
  ).copyWith(
    primary: AppColors.primary,
    primaryContainer: AppColors.m3PrimaryContainer,
    onPrimaryContainer: AppColors.m3OnPrimaryContainer,
    secondary: AppColors.primaryLight,
    secondaryContainer: AppColors.m3SecondaryContainer,
    surface: AppColors.surface,
    surfaceContainerHighest: AppColors.m3Surface,
    background: AppColors.bg,
  ),
  navigationBarTheme: NavigationBarThemeData(
    backgroundColor: Colors.white,
    indicatorColor: AppColors.m3PrimaryContainer,
    labelTextStyle: WidgetStateProperty.all(
      const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
    ),
    height: 72,
  ),
  cardTheme: CardTheme(
    elevation: 0,
    shape: RoundedRectangleBorder(borderRadius: AppRadius.lg),
    color: Colors.white,
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      minimumSize: const Size(double.infinity, 52),
      shape: RoundedRectangleBorder(borderRadius: AppRadius.md),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
    ),
  ),
);
```

---

## iOS CupertinoThemeData

```dart
// lib/core/theme/ios_theme.dart
CupertinoThemeData iosTheme() => const CupertinoThemeData(
  primaryColor: AppColors.primary,
  scaffoldBackgroundColor: AppColors.iosBg,
  barBackgroundColor: Color(0xB8F2F2F7),   // 72% opacity glass
  brightness: Brightness.light,
  textTheme: CupertinoTextThemeData(
    navLargeTitleTextStyle: TextStyle(
      fontSize: 34,
      fontWeight: FontWeight.w800,
      color: AppColors.fg,
      letterSpacing: -0.8,
    ),
    navTitleTextStyle: TextStyle(
      fontSize: 17,
      fontWeight: FontWeight.w600,
      color: AppColors.fg,
    ),
  ),
);
```

---

## Liquid Glass Component (iOS)

Use this widget wherever iOS requires glass material (tab bar, nav bar, overlaid cards):

```dart
// lib/core/widgets/glass_surface.dart
import 'dart:ui';

class GlassSurface extends StatelessWidget {
  final Widget child;
  final double blur;
  final Color tint;
  final BorderRadius? radius;

  const GlassSurface({
    required this.child,
    this.blur = 24,
    this.tint = const Color(0xB8F2F2F7),
    this.radius,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: radius ?? BorderRadius.zero,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          decoration: BoxDecoration(
            color: tint,
            borderRadius: radius,
            border: Border(
              top: BorderSide(
                color: Colors.white.withOpacity(0.35),  // specular top edge
                width: 0.5,
              ),
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}
```

---

## Points Badge Widget (shared)

```dart
// lib/core/widgets/points_badge.dart
class PointsBadge extends ConsumerWidget {
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final points = ref.watch(pointsProvider);
    final isLow = points < 10;

    return GestureDetector(
      onTap: onTap ?? () => context.push('/earn-points'),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isLow
            ? AppColors.warning.withOpacity(0.15)
            : AppColors.m3PrimaryContainer,
          borderRadius: AppRadius.pill,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.monetization_on_rounded,
              size: 14,
              color: isLow ? AppColors.warning : AppColors.primary,
            ),
            const SizedBox(width: 4),
            Text(
              '$points đ',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: isLow ? AppColors.warning : AppColors.m3OnPrimaryContainer,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```
