// lib/features/onboarding/language_select_screen.dart
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';
import '../../core/services/language_service.dart';

const _languageNames = {
  'vi': 'Tiếng Việt', 'en': 'English', 'zh': '中文 (简体)',
  'ja': '日本語', 'ko': '한국어', 'es': 'Español',
  'fr': 'Français', 'de': 'Deutsch', 'pt': 'Português',
  'ru': 'Русский', 'id': 'Indonesia', 'th': 'ภาษาไทย',
  'ar': 'العربية', 'hi': 'हिन्दी', 'it': 'Italiano',
  'tr': 'Türkçe', 'nl': 'Nederlands',
};

const _languageFlags = {
  'vi': '🇻🇳', 'en': '🇺🇸', 'zh': '🇨🇳', 'ja': '🇯🇵', 'ko': '🇰🇷',
  'es': '🇪🇸', 'fr': '🇫🇷', 'de': '🇩🇪', 'pt': '🇧🇷', 'ru': '🇷🇺',
  'id': '🇮🇩', 'th': '🇹🇭', 'ar': '🇸🇦', 'hi': '🇮🇳', 'it': '🇮🇹',
  'tr': '🇹🇷', 'nl': '🇳🇱',
};

class LanguageSelectScreen extends ConsumerStatefulWidget {
  const LanguageSelectScreen({super.key});
  @override ConsumerState<LanguageSelectScreen> createState() => _LanguageSelectScreenState();
}

class _LanguageSelectScreenState extends ConsumerState<LanguageSelectScreen> {
  String _search = '';
  late String _selected;

  @override
  void initState() {
    super.initState();
    _selected = ref.read(localeProvider).languageCode;
  }

  List<Locale> get _filtered => kSupportedLocales
    .where((l) => _languageNames[l.languageCode]!
      .toLowerCase().contains(_search.toLowerCase()))
    .toList();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(l10n.selectLanguage, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 20)),
        automaticallyImplyLeading: false,
      ),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: TextField(
            decoration: InputDecoration(
              hintText: l10n.searchLanguage,
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              filled: true, fillColor: AppColors.surface,
            ),
            onChanged: (v) => setState(() => _search = v),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: _filtered.length,
            itemBuilder: (_, i) {
              final locale = _filtered[i];
              final code = locale.languageCode;
              final isSelected = code == _selected;
              return ListTile(
                leading: Text(_languageFlags[code] ?? '🌐', style: const TextStyle(fontSize: 24)),
                title: Text(_languageNames[code] ?? code,
                  style: TextStyle(fontWeight: isSelected ? FontWeight.w700 : FontWeight.normal)),
                trailing: isSelected ? const Icon(Icons.check_circle, color: AppColors.primary) : null,
                onTap: () => setState(() => _selected = code),
              );
            },
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, MediaQuery.of(context).padding.bottom + 16),
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
              ),
              onPressed: () async {
                await ref.read(localeProvider.notifier).setLocale(Locale(_selected));
                if (!context.mounted) return;
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go(Routes.onboarding);
                }
              },
              child: Text(l10n.continueButton, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
          ),
        ),
      ]),
    );
  }
}
