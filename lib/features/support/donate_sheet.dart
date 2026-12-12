import 'package:flutter/material.dart';

import '../../core/l10n/generated/app_localizations.dart';
import '../../core/support/donate_service.dart';
import '../../core/theme/app_colors.dart';

/// Opens the tip picker (2 / 5 / 10 / 20 USD).
Future<void> showDonateSheet(BuildContext context,
    {DonateService? service}) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
    builder: (_) => DonateSheet(service: service ?? DonateService()),
  );
}

class DonateSheet extends StatelessWidget {
  const DonateSheet({super.key, required this.service});
  final DonateService service;

  Future<void> _pick(BuildContext context, String id) async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final nav = Navigator.of(context);
    final r = await service.donate(id);
    if (r == DonateResult.cancelled) return;
    nav.pop();
    messenger.showSnackBar(SnackBar(
        content: Text(
            r == DonateResult.thanks ? l.donateThanks : l.donateUnavailable)));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(l.donateTitle,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text(l.donateBody,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: AppColors.textSecondary, fontSize: 13, height: 1.5)),
          const SizedBox(height: 16),
          Wrap(spacing: 12, runSpacing: 12, children: [
            for (final e in kDonateTiers.entries)
              OutlinedButton(
                key: ValueKey('donate_${e.key}'),
                onPressed: () => _pick(context, e.value),
                child: Text('\$${e.key}'),
              ),
          ]),
          const SizedBox(height: 8),
          TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l.donateNotNow)),
        ]),
      ),
    );
  }
}

/// Small card: invitation with a button that opens [showDonateSheet].
class DonateCard extends StatelessWidget {
  const DonateCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Container(
      key: const ValueKey('donate_card'),
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(l.donateCardText,
            style: const TextStyle(fontSize: 13, height: 1.5)),
        const SizedBox(height: 8),
        TextButton(
            onPressed: () => showDonateSheet(context),
            child: Text(l.donateCardButton)),
      ]),
    );
  }
}
