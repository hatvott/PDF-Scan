# Adaptive Platform UI Guide

## Core Principle

**One codebase, two platform personalities.**

- Business logic, services, providers, data models: 100% shared
- UI shell (~15-20% of code): switches per platform via `Platform.isIOS`
- Use `flutter_platform_widgets` for the most common adaptive pairs

---

## Setup

```dart
// main.dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await _initHiveAdapters();
  runApp(const ProviderScope(child: FreePdfScannerApp()));
}

class FreePdfScannerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PlatformApp.router(
      routerConfig: router,
      title: 'Free PDF Scanner',
      material: (_, __) => MaterialAppData(theme: androidTheme()),
      cupertino: (_, __) => CupertinoAppData(theme: iosTheme()),
    );
  }
}
```

---

## Navigation Shell

### Android — M3 NavigationBar

```dart
// features/home/home_shell.dart (Android)
class AndroidHomeShell extends StatefulWidget { ... }

class _AndroidHomeShellState extends State<AndroidHomeShell> {
  int _idx = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: _pages[_idx],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _idx,
        onDestinationSelected: (i) => setState(() => _idx = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Trang chủ',
          ),
          NavigationDestination(
            icon: Icon(Icons.folder_outlined),
            selectedIcon: Icon(Icons.folder_rounded),
            label: 'Thư viện',
          ),
          NavigationDestination(
            icon: Icon(Icons.monetization_on_outlined),
            selectedIcon: Icon(Icons.monetization_on_rounded),
            label: 'Điểm',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings_rounded),
            label: 'Cài đặt',
          ),
        ],
      ),
      floatingActionButton: _idx == 0 ? const ScanFab() : null,
    );
  }
}
```

### iOS — Glass Tab Bar

```dart
// features/home/home_shell.dart (iOS)
class IosHomeShell extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        backgroundColor: Colors.transparent,
        activeColor: AppColors.primary,
        inactiveColor: AppColors.muted,
        items: const [
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.house_fill), label: 'Trang chủ'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.folder_fill), label: 'Thư viện'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.money_dollar_circle_fill), label: 'Điểm'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.settings_solid), label: 'Cài đặt'),
        ],
      ),
      tabBuilder: (_, i) => CupertinoTabView(
        builder: (_) => [
          const HomeScreen(),
          const LibraryScreen(),
          const EarnPointsScreen(),
          const SettingsScreen(),
        ][i],
      ),
    );
    // Wrap tab bar in GlassSurface for Liquid Glass effect
    // via MediaQuery padding trick or using extendBody: true
  }
}

// Platform routing — pick the right shell
Widget buildShell() {
  return Platform.isIOS ? IosHomeShell() : AndroidHomeShell();
}
```

---

## App Bar

### Android — M3 TopAppBar

```dart
AppBar(
  title: const Text('Trang chủ'),
  backgroundColor: AppColors.bg,
  elevation: 0,
  scrolledUnderElevation: 1,
  actions: [
    PointsBadge(),
    const SizedBox(width: 8),
    IconButton(icon: const Icon(Icons.search_rounded), onPressed: () {}),
    IconButton(icon: const Icon(Icons.notifications_none_rounded), onPressed: () {}),
    const SizedBox(width: 4),
  ],
)
```

### iOS — Large Title + Glass

```dart
CupertinoSliverNavigationBar(
  largeTitle: const Text('Trang chủ'),
  backgroundColor: Colors.transparent,    // glass handled by GlassSurface
  trailing: Row(
    mainAxisSize: MainAxisSize.min,
    children: [PointsBadge(), const SizedBox(width: 8), ...],
  ),
)
```

---

## PlatformWidget Helper

```dart
// lib/core/widgets/platform_widget.dart
class PlatformWidget extends StatelessWidget {
  final Widget android;
  final Widget ios;

  const PlatformWidget({required this.android, required this.ios, super.key});

  @override
  Widget build(BuildContext context) => Platform.isIOS ? ios : android;
}
```

Usage:
```dart
PlatformWidget(
  android: NavigationBar(...),
  ios: GlassSurface(child: CupertinoTabBar(...)),
)
```

---

## Card Components

### Android M3 Card

```dart
Widget androidCard({required Widget child, Color? color}) {
  return Material(
    elevation: 0,
    color: color ?? Colors.white,
    borderRadius: AppRadius.lg,
    child: InkWell(
      borderRadius: AppRadius.lg,
      child: Padding(padding: const EdgeInsets.all(16), child: child),
    ),
  );
}
```

### iOS Grouped List Row

```dart
Widget iosListRow({required Widget child, VoidCallback? onTap}) {
  return CupertinoListTile(
    backgroundColor: Colors.white,
    title: child,
    onTap: onTap,
  );
}
```

---

## Buttons

```dart
// Primary action button
Widget primaryButton({required String label, required VoidCallback onPressed}) {
  if (Platform.isIOS) {
    return CupertinoButton.filled(
      borderRadius: const BorderRadius.all(Radius.circular(14)),
      color: AppColors.primary,
      onPressed: onPressed,
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
    );
  }
  return FilledButton(
    onPressed: onPressed,
    child: Text(label),
  );
}

// Secondary / tonal button
Widget secondaryButton({required String label, required VoidCallback onPressed}) {
  if (Platform.isIOS) {
    return CupertinoButton(
      color: AppColors.primarySurface,
      borderRadius: const BorderRadius.all(Radius.circular(14)),
      onPressed: onPressed,
      child: Text(label, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
    );
  }
  return FilledButton.tonal(onPressed: onPressed, child: Text(label));
}
```

---

## Scan FAB

```dart
// lib/core/widgets/scan_fab.dart
class ScanFab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return Positioned(
        bottom: 84,   // above tab bar
        right: 20,
        child: GestureDetector(
          onTap: () => context.push('/scan'),
          child: Container(
            width: 60, height: 60,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
              boxShadow: AppShadows.fab,
            ),
            child: const Icon(CupertinoIcons.viewfinder, color: Colors.white, size: 26),
          ),
        ),
      );
    }
    // Android: Extended FAB
    return FloatingActionButton.extended(
      onPressed: () => context.push('/scan'),
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: AppRadius.md),
      label: const Text('Scan', style: TextStyle(fontWeight: FontWeight.w700)),
      icon: const Icon(Icons.document_scanner_rounded),
    );
  }
}
```

---

## Camera Screen — Dark UI (shared)

Camera is full-screen dark on both platforms. No nav bar. Platform diff:
- Android: system nav bar `#0F1117` background, 48px gestural indicator
- iOS: Dynamic Island 120×37px at top center, home indicator white bar

```dart
// Camera top area for iOS
Widget _buildDynamicIsland() {
  if (!Platform.isIOS) return const SizedBox.shrink();
  return Positioned(
    top: 12, left: 0, right: 0,
    child: Center(
      child: Container(
        width: 120, height: 37,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    ),
  );
}
```

---

## Dialogs & Alerts

```dart
void showAppDialog(BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  VoidCallback? onConfirm,
}) {
  showAdaptiveDialog(
    context: context,
    builder: (_) => AlertDialog.adaptive(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Huỷ')),
        TextButton(
          onPressed: () { Navigator.pop(context); onConfirm?.call(); },
          child: Text(confirmLabel, style: const TextStyle(color: AppColors.primary)),
        ),
      ],
    ),
  );
}
```

---

## Segmented Control

```dart
// Filter picker, quality picker
Widget segmentedControl({
  required List<String> options,
  required int selected,
  required ValueChanged<int> onChanged,
}) {
  if (Platform.isIOS) {
    return CupertinoSegmentedControl<int>(
      children: {for (var i = 0; i < options.length; i++) i: Text(options[i])},
      groupValue: selected,
      onValueChanged: onChanged,
      selectedColor: AppColors.primary,
    );
  }
  // Android: M3 segmented button row
  return SegmentedButton<int>(
    segments: options.asMap().entries.map((e) =>
      ButtonSegment(value: e.key, label: Text(e.value))
    ).toList(),
    selected: {selected},
    onSelectionChanged: (s) => onChanged(s.first),
    style: SegmentedButton.styleFrom(
      selectedBackgroundColor: AppColors.m3PrimaryContainer,
      selectedForegroundColor: AppColors.m3OnPrimaryContainer,
    ),
  );
}
```

---

## Checklist Before Shipping Any Screen

- [ ] Does the screen use `Platform.isIOS` to switch navigation component?
- [ ] Android: uses M3 components (`NavigationBar`, `FilledButton`, `Card`, `Chip`)?
- [ ] iOS: uses `CupertinoNavigationBar` or Large Title, glass effect on tab bar?
- [ ] Hit targets ≥ 44px on iOS, ≥ 48dp on Android?
- [ ] Points badge visible in app bar on screens where scanning is possible?
- [ ] Ad strip or native ad card present per placement map in PROJECT_SPEC.md?
- [ ] Dark screens (camera, crop, enhance, ai-clean) handle both Dynamic Island (iOS) and gesture nav bar (Android)?
- [ ] No content overlaps with system areas (use `SafeArea` / `MediaQuery.padding`)?
