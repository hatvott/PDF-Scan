/// Static sponsor card shown on Home and after a successful export.
/// All content lives here. Set [kSponsor] to null to hide the card.
/// No ad SDK, no network: the card is plain text, and the optional [url]
/// is opened only when the user taps it.
class SponsorConfig {
  const SponsorConfig({required this.name, required this.taglines, this.url});

  /// Brand name, not translated.
  final String name;

  /// Short line per language code. Falls back to 'en'.
  final Map<String, String> taglines;

  /// Optional https link opened in the browser on tap.
  final String? url;

  String taglineFor(String languageCode) =>
      taglines[languageCode] ?? taglines['en'] ?? '';
}

/// DEMO content: placeholder, not a real sponsor. Replace with the signed
/// sponsor's text (or null) before release.
// Nullable on purpose: null hides the card.
// ignore: unnecessary_nullable_for_final_variable_declarations
const SponsorConfig? kSponsor = SponsorConfig(
  name: 'Demo Sponsor',
  taglines: {
    'en': 'Demo content. Your brand and one short line go here.',
    'vi': 'Nội dung mẫu. Tên thương hiệu và một câu ngắn của nhà tài trợ đặt ở đây.',
  },
);
