import 'dart:convert';
import 'dart:io' show Platform;

import 'package:flutter/services.dart' show rootBundle;

/// One VHS app listed in the cross-promotion screen.
class VhsApp {
  const VhsApp({
    required this.id,
    required this.name,
    required this.descEn,
    required this.descVi,
    this.play = '',
    this.appstore = '',
  });

  final String id;
  final String name;
  final String descEn;
  final String descVi;
  final String play;
  final String appstore;

  String desc(String languageCode) => languageCode == 'vi' ? descVi : descEn;

  /// Store link for the current platform, or null when not set yet.
  String? get storeUrl {
    final url = (Platform.isIOS ? appstore : play).trim();
    return url.isEmpty ? null : url;
  }

  factory VhsApp.fromJson(Map<String, dynamic> j) => VhsApp(
        id: (j['id'] ?? '') as String,
        name: (j['name'] ?? '') as String,
        descEn: (j['desc_en'] ?? '') as String,
        descVi: (j['desc_vi'] ?? '') as String,
        play: (j['play'] ?? '') as String,
        appstore: (j['appstore'] ?? '') as String,
      );
}

/// Parses the config JSON and drops the current app. Bad input gives an
/// empty list, never an exception.
List<VhsApp> parseVhsApps(String source) {
  try {
    final data = jsonDecode(source) as Map<String, dynamic>;
    final current = (data['currentAppId'] ?? '') as String;
    final list = (data['apps'] as List?) ?? const [];
    return [
      for (final e in list)
        if (e is Map<String, dynamic>) VhsApp.fromJson(e),
    ].where((a) => a.id.isNotEmpty && a.id != current).toList();
  } catch (_) {
    return const [];
  }
}

Future<List<VhsApp>> loadVhsApps() async {
  try {
    return parseVhsApps(await rootBundle.loadString('assets/config/vhs_apps.json'));
  } catch (_) {
    return const [];
  }
}

/// Community link and share link from the config. Empty string = not set.
class VhsLinks {
  const VhsLinks({this.community = '', this.share = ''});
  final String community;
  final String share;
}

VhsLinks parseVhsLinks(String source) {
  try {
    final d = jsonDecode(source) as Map<String, dynamic>;
    return VhsLinks(
      community: ((d['communityUrl'] ?? '') as String).trim(),
      share: ((d['shareUrl'] ?? '') as String).trim(),
    );
  } catch (_) {
    return const VhsLinks();
  }
}

Future<VhsLinks> loadVhsLinks() async {
  try {
    return parseVhsLinks(await rootBundle.loadString('assets/config/vhs_apps.json'));
  } catch (_) {
    return const VhsLinks();
  }
}
