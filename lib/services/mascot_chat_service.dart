import 'dart:convert';

import 'package:http/http.dart' as http;

/// عميل مساعد الماسكوت — بيكلم نقطة السيرفر الخاصة بالموقع فقط.
/// مفيش أي مفتاح Gemini في التطبيق؛ المفتاح على سيرفر Vercel.
/// ملحوظة: مفتاح Gemini لسه ما اتحطش على حساب Vercel الجديد،
/// فالمساعد هيرجع fallback لحد ما أحمد يحطه هناك.
class MascotChatService {
  MascotChatService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static final Uri endpoint =
      Uri.parse('https://masrykoo-website-chi.vercel.app/api/mascot-chat');

  static const String fallbackReply =
      'المساعد مش متاح دلوقتي، بس تقدر تتصفح خدماتنا وباقاتنا من التطبيق، أو تبعت طلبك من شاشة تواصل معنا وهنرد عليك في أقرب وقت.';

  /// [history] أزواج (role, text) حيث role إما user أو assistant.
  Future<({String reply, bool fallback})> sendMessage(
    String message,
    List<({String role, String text})> history,
  ) async {
    try {
      final response = await _client
          .post(
            endpoint,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'message': message,
              'history': history
                  .take(8)
                  .map((item) => {'role': item.role, 'text': item.text})
                  .toList(),
            }),
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode != 200) {
        return (reply: fallbackReply, fallback: true);
      }
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final reply = data['reply'];
      if (reply is! String || reply.trim().isEmpty) {
        return (reply: fallbackReply, fallback: true);
      }
      return (reply: reply, fallback: data['fallback'] == true);
    } catch (_) {
      // غياب شبكة أو انتهاء مهلة — fallback مهذب بدل الوقوع.
      return (reply: fallbackReply, fallback: true);
    }
  }
}
