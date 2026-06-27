// lib/features/settings/privacy_screen.dart
import 'package:flutter/material.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F8FA), elevation: 0,
        title: const Text('Chính sách bảo mật', style: TextStyle(fontWeight: FontWeight.w700)),
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.of(context).pop()),
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: const [
        // 3 commitment cards
        _CommitmentCard(icon: '🔒', title: 'Dữ liệu của bạn ở trên thiết bị',
          body: 'Tài liệu scan không bao giờ rời khỏi thiết bị của bạn. Chúng tôi không upload, không lưu trữ, không phân tích nội dung tài liệu.'),
        SizedBox(height: 12),
        _CommitmentCard(icon: '📵', title: 'Không tracking cá nhân',
          body: 'Chúng tôi chỉ thu thập dữ liệu crash ẩn danh (Firebase Crashlytics) để cải thiện ứng dụng. Không có ID người dùng, không có hành vi browsing.'),
        SizedBox(height: 12),
        _CommitmentCard(icon: '🚫', title: 'Không bán dữ liệu',
          body: 'Chúng tôi không bao giờ bán, trao đổi, hoặc chia sẻ thông tin cá nhân với bên thứ ba vì mục đích thương mại.'),
        SizedBox(height: 24),

        // Full policy text
        Text('Chính sách đầy đủ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
        SizedBox(height: 12),
        _PolicySection(title: 'Thông tin chúng tôi thu thập', body:
          'Chúng tôi thu thập dữ liệu crash ẩn danh và thông tin thiết bị (loại máy, phiên bản OS) để cải thiện ứng dụng thông qua Firebase Crashlytics. '
          'Chúng tôi không thu thập tên, email, địa chỉ, hoặc nội dung tài liệu của bạn.'),
        _PolicySection(title: 'Dữ liệu tài liệu', body:
          'Tất cả ảnh scan và PDF được lưu cục bộ trên thiết bị của bạn trong thư mục riêng tư của ứng dụng. '
          'Chúng không được sync lên cloud trừ khi bạn chủ động chia sẻ qua nút Share.'),
        _PolicySection(title: 'Quảng cáo', body:
          'Chúng tôi sử dụng Google AdMob để hiển thị quảng cáo. AdMob có thể thu thập dữ liệu thiết bị theo chính sách của Google. '
          'Người dùng EEA sẽ được yêu cầu đồng ý trước khi hiển thị quảng cáo được cá nhân hóa. '
          'Nâng cấp Pro sẽ xóa toàn bộ quảng cáo.'),
        _PolicySection(title: 'Mua hàng trong ứng dụng', body:
          'Giao dịch mua Pro được xử lý bởi Apple App Store hoặc Google Play. '
          'Chúng tôi không lưu trữ thông tin thẻ tín dụng. RevenueCat được sử dụng để xác minh mua hàng.'),
        _PolicySection(title: 'Liên hệ', body:
          'Nếu bạn có câu hỏi về chính sách bảo mật, liên hệ: privacy@freepdfscanner.app'),
        SizedBox(height: 32),
        Text('Cập nhật lần cuối: 27/06/2026',
          style: TextStyle(fontSize: 12, color: Color(0xFF9CA3AF)), textAlign: TextAlign.center),
      ]),
    );
  }
}

class _CommitmentCard extends StatelessWidget {
  final String icon, title, body;
  const _CommitmentCard({required this.icon, required this.title, required this.body});
  @override Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(icon, style: const TextStyle(fontSize: 24)),
      const SizedBox(width: 16),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
        const SizedBox(height: 4),
        Text(body, style: const TextStyle(color: Color(0xFF6B7280), fontSize: 13, height: 1.5)),
      ])),
    ]),
  );
}

class _PolicySection extends StatelessWidget {
  final String title, body;
  const _PolicySection({required this.title, required this.body});
  @override Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
      const SizedBox(height: 6),
      Text(body, style: const TextStyle(color: Color(0xFF6B7280), fontSize: 13, height: 1.6)),
    ]),
  );
}
