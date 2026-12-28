import 'package:flutter/material.dart';

import '../services/mascot_chat_service.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

/// شاشة محادثة مساعد الماسكوت — نفس هوية الموقع، وبتتصل بنقطة
/// السيرفر الخاصة بالموقع من غير أي مفتاح في التطبيق.
class MascotChatScreen extends StatefulWidget {
  const MascotChatScreen({super.key, this.service});

  final MascotChatService? service;

  @override
  State<MascotChatScreen> createState() => _MascotChatScreenState();
}

class _ChatMessage {
  const _ChatMessage({required this.fromMascot, required this.text});

  final bool fromMascot;
  final String text;
}

class _MascotChatScreenState extends State<MascotChatScreen> {
  late final MascotChatService _service = widget.service ?? MascotChatService();
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<_ChatMessage> _messages = const [
    _ChatMessage(fromMascot: true, text: 'أقدر أساعدك إزاي؟'),
  ].toList();
  bool _sending = false;

  static const List<String> _quickPrompts = [
    'إيه خدمات مصريكو ميديا؟',
    'إيه الباقات المتاحة؟',
    'إزاي أتواصل مع الفريق؟',
  ];

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 320),
          curve: kSiteEase,
        );
      }
    });
  }

  Future<void> _send(String raw) async {
    final text = raw.trim();
    if (text.isEmpty || _sending) return;

    final history = _messages
        .skip(1)
        .map(
          (item) => (
            role: item.fromMascot ? 'assistant' : 'user',
            text: item.text,
          ),
        )
        .toList();

    setState(() {
      _messages.add(_ChatMessage(fromMascot: false, text: text));
      _sending = true;
      _controller.clear();
    });
    _scrollToEnd();

    final result = await _service.sendMessage(text, history);
    if (!mounted) return;
    setState(() {
      _messages.add(_ChatMessage(fromMascot: true, text: result.reply));
      _sending = false;
    });
    _scrollToEnd();
  }

  @override
  Widget build(BuildContext context) {
    return CosmicScaffold(
      title: 'مساعد مصريكو ميديا',
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Text(
              'اسألني عن خدمات وباقات مصريكو ميديا',
              style: TextStyle(color: AppColors.sky, fontSize: 12.5),
            ),
          ),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length + (_sending ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _messages.length) {
                  // نقط كتابة متحركة زي معاينة HTML المعتمدة.
                  return const Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 10),
                      child: TypingDots(),
                    ),
                  );
                }
                final message = _messages[index];
                return _Bubble(fromMascot: message.fromMascot, text: message.text);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 8,
              children: [
                for (final prompt in _quickPrompts)
                  ActionChip(
                    label: Text(prompt),
                    onPressed: _sending ? null : () => _send(prompt),
                  ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      maxLength: 500,
                      textInputAction: TextInputAction.send,
                      onSubmitted: _send,
                      decoration: const InputDecoration(
                        hintText: 'اكتب استفسارك هنا...',
                        counterText: '',
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    tooltip: 'إرسال الرسالة',
                    onPressed:
                        _sending ? null : () => _send(_controller.text),
                    icon: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.fromMascot, required this.text});

  final bool fromMascot;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: fromMascot ? AlignmentDirectional.centerStart : AlignmentDirectional.centerEnd,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.86,
        ),
        decoration: BoxDecoration(
          color: fromMascot ? AppColors.surface : AppColors.blue,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(fromMascot ? 4 : 16),
            bottomRight: Radius.circular(fromMascot ? 16 : 4),
          ),
          border: fromMascot
              ? Border.all(color: AppColors.sky.withValues(alpha: 0.35))
              : null,
        ),
        child: Text(
          text,
          style: const TextStyle(color: AppColors.cloudWhite, height: 1.5),
        ),
      ),
    );
  }
}
