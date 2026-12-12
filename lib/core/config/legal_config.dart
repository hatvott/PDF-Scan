/// Single place for the legal identity and contact shown in the privacy policy.
///
/// TODO(legal): confirm with the Director before release. [kLegalEntityName]
/// is the registered company name and stays null until it is confirmed (the
/// policy then omits the line). [kPrivacyContactEmail] reuses the support
/// address already in Settings; confirm it is the address for data requests,
/// or replace it with a dedicated one.
// Tạm dùng tên ngắn VHS (13/12/2026); thay bằng tên pháp nhân đầy đủ khi có.
const String kLegalEntityName = 'VHS';
const String kPrivacyContactEmail = 'evotek.ai@gmail.com';
