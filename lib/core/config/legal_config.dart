/// Single place for the legal identity and contact shown in the privacy policy.
///
/// TODO(legal): confirm with the Director before release. [kLegalEntityName]
/// is the registered company name and stays null until it is confirmed (the
/// policy then omits the line). [kPrivacyContactEmail] reuses the support
/// address already in Settings; confirm it is the address for data requests,
/// or replace it with a dedicated one.
const String? kLegalEntityName = null;
const String kPrivacyContactEmail = 'evotek.ai@gmail.com';
