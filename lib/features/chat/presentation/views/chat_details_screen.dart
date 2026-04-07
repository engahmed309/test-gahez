import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
import 'package:gahez_egypt/features/home/domain/entity/current_user_entity.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart' hide TextDirection;

import '../../../../core/utils/functions/signal_r.dart';
import '../managers/chat_messages/chat_messages_cubit.dart';
import '../managers/send_message/send_message_cubit.dart';

class ChatDetailsScreen extends StatefulWidget {
  const ChatDetailsScreen({super.key, required this.args});
  final Map<String, dynamic> args;

  @override
  State<ChatDetailsScreen> createState() => _ChatDetailsScreenState();
}

class _ChatDetailsScreenState extends State<ChatDetailsScreen> {
  final _scrollController = ScrollController();
  final _textController = TextEditingController();

  late final String _currentUserId;

  // رسائل لحظية واردة من SignalR (من الآخرين فقط)
  final List<ChatMessage> _liveMessages = [];

  // خدمة SignalR (بدون توكن)
  late final ChatHubService _hub;

  // هل حصل تغيير يستدعي إبلاغ الشاشة اللي رجعنا لها؟
  bool _changed = false;

  // ===== Helpers: تنسيق الوقت 12 ساعة بالعربي (صباحًا/مساءً) =====
  String _formatTime12(DateTime dt) {
    final s = DateFormat('hh:mm a', 'ar').format(dt.toLocal());
    return s.replaceAll('ص', 'صباحًا').replaceAll('م', 'مساءً');
  }

  @override
  void initState() {
    super.initState();

    _currentUserId = Hive.box<CurrentUserEntity>(
      kCurrentUserBox,
    ).get(kCurrentUserBox)!.id!;

    _hub = ChatHubService(hubUrl: 'https://gahez.runasp.net/chatHub');

    // الاستماع لحدث استقبال الرسائل
    _hub.onReceiveMessage((args) {
      final newMsgs = _parseIncoming(args);
      if (newMsgs.isEmpty) return;
      setState(() {
        _liveMessages.insertAll(0, newMsgs);
      });
    });

    // connect -> join
    _connectThenJoin();

    // تحميل رسائل التاريخ مرة واحدة
    context.read<ChatMessagesCubit>().getChatMessages(
      conversationId: widget.args['conversationId'],
      userId: _currentUserId,
    );
  }

  // اتصال ثم انضمام للمحادثة
  Future<void> _connectThenJoin() async {
    try {
      await _hub.connect();
    } catch (e) {
      _toast(context.locale.translate("connection_failed") ?? 'فشل الاتصال بالسيرفر: $e');
      return;
    }
    try {
      await _hub.joinConversation(widget.args['conversationId']);
    } catch (e) {
      _toast(context.locale.translate("join_failed") ?? 'فشل الانضمام للمحادثة: $e');
    }
  }

  // تحويل الـ args القادمة من الهَب إلى رسائل UI
  // وتجاهُل أي رسالة senderId == _currentUserId
  List<ChatMessage> _parseIncoming(List<Object?> args) {
    final out = <ChatMessage>[];
    if (args.isEmpty) return out;

    if (args.first is Map) {
      for (final e in args) {
        if (e is Map) {
          final m = Map<String, dynamic>.from(e);

          // تجاهل رسائل نفس المستخدم الحالي
          final senderId = (m['senderId'] ?? '').toString();
          if (senderId == _currentUserId) continue;

          final sentAt =
              DateTime.tryParse(m['createdAt']?.toString() ?? '')?.toLocal() ??
              DateTime.now();

          out.add(
            ChatMessage(
              id: (m['id'] ?? '').toString(),
              text: (m['content'] ?? '').toString(),
              sentAt: sentAt,
              isMe: false,
              isRead: m['isRead'] == true,
            ),
          );
        }
      }
    }
    return out;
  }

  void _toast(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: const Duration(seconds: 2)),
    );
  }

  @override
  void dispose() {
    _hub.dispose();
    _scrollController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      // رجّع قيمة _changed عند الباك (سواء زر الهاردوير أو السهم)
      onWillPop: () async {
        Navigator.pop(context, _changed);
        return false;
      },
      child: Scaffold(
        backgroundColor: const Color(0xffEFF5FB),
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          automaticallyImplyLeading: false,
          leading: BackButton(
            onPressed: () => Navigator.pop(context, _changed),
          ),
          title: Text(
            widget.args['otherUserName'],
            style: const TextStyle(
              color: Colors.black,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),

        // ====== استماع لنتائج إرسال الرسالة لإضافة الرسالة/عرض الخطأ ======
        body: BlocListener<SendMessageCubit, SendMessageState>(
          listener: (context, state) {
            if (state is SendMessageSuccessful) {
              final createdAtStr = state.sendMessage.data?.createdAt ?? '';
              final createdAt =
                  DateTime.tryParse(createdAtStr.toString())?.toLocal() ??
                  DateTime.now();

              final newMsg = ChatMessage(
                id: state.sendMessage.data?.id ?? '',
                text: state.sendMessage.data?.content ?? '',
                sentAt: createdAt,
                isMe: true,
                isRead: false,
              );

              setState(() {
                _liveMessages.add(newMsg);
                _changed = true; // حصل تغيير فعلاً (بعت رسالة)
              });
              _textController.clear();

              if (_scrollController.hasClients) {
                // مع reverse=true, offset=0 هو نهاية الليست (أسفل)
                _scrollController.animateTo(
                  0,
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                );
              }
            } else if (state is SendMessageFailed) {
              _toast('${context.locale.translate("send_message_failed") ?? "فشل إرسال الرسالة"}: ${state.message}');
            }
          },
          child: Column(
            children: [
              Expanded(
                child: BlocBuilder<ChatMessagesCubit, ChatMessagesState>(
                  builder: (context, state) {
                    // 1) اجمع history حسب الحالة
                    List<ChatMessage> history = [];

                    if (state is ChatMessagesSuccessful) {
                      final model = state.chatMessages;
                      final data = model.data;
                      final apiMsgs = data?.messages ?? const [];

                      history = apiMsgs.map<ChatMessage>((m) {
                        return ChatMessage(
                          id: m.id ?? '',
                          text: m.content ?? '',
                          sentAt: DateTime.parse(
                            m.createdAt!.toString(),
                          ).toLocal(),
                          isMe: m.senderId == _currentUserId,
                          isRead: m.isRead == true,
                        );
                      }).toList();
                    }
                    // في اللودينج/الفشل، history تظل فاضية، عشان نعرض liveMessages فقط.

                    // 2) ادمج التاريخي مع اللحظي ورتّبهم
                    final messages = <ChatMessage>[...history, ..._liveMessages]
                      ..sort((a, b) => a.sentAt.compareTo(b.sentAt));

                    if (state is ChatMessagesLoading &&
                        history.isEmpty &&
                        _liveMessages.isEmpty) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: kPrimaryColor,
                        ),
                      );
                    }

                    return _ChatList(
                      messages: messages,
                      scrollController: _scrollController,
                      formatTime12: _formatTime12,
                    );
                  },
                ),
              ),

              // 👇 الكومبوزر برا البلوبuilder علشان يفضل ظاهر دايمًا
              _MessageComposer(
                controller: _textController,
                onSend: () {
                  final msg = _textController.text.trim();
                  if (msg.isEmpty) return;
                  context.read<SendMessageCubit>().sendMessage(
                    conversationId: widget.args['conversationId'],
                    senderId: _currentUserId,
                    message: msg,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// نموذج العرض للرسالة (UI)
class ChatMessage {
  final String id;
  final String text;
  final DateTime sentAt;
  final bool isMe;
  final bool isRead;

  ChatMessage({
    required this.id,
    required this.text,
    required this.sentAt,
    required this.isMe,
    this.isRead = false,
  });
}

class _DateDivider {
  final DateTime date;
  _DateDivider(this.date);
}

class _DateChip extends StatelessWidget {
  final String label;
  const _DateChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          const Expanded(child: Divider(thickness: 0.8)),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 8),
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          const Expanded(child: Divider(thickness: 0.8)),
        ],
      ),
    );
  }
}

class _ChatList extends StatelessWidget {
  const _ChatList({
    required this.messages,
    required this.scrollController,
    required this.formatTime12,
  });

  final List<ChatMessage> messages;
  final ScrollController scrollController;
  final String Function(DateTime) formatTime12;

  @override
  Widget build(BuildContext context) {
    final items = <Object>[];
    DateTime? currentDay;
    for (final m in messages) {
      final d = DateTime(m.sentAt.year, m.sentAt.month, m.sentAt.day);
      if (currentDay == null ||
          d.year != currentDay.year ||
          d.month != currentDay.month ||
          d.day != currentDay.day) {
        currentDay = d;
        items.add(_DateDivider(d));
      }
      items.add(m);
    }

    return Directionality(
      textDirection: TextDirection.rtl,
      child: ListView.builder(
        controller: scrollController,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        reverse: true, // آخر رسالة تبقى تحت
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[items.length - 1 - index]; // مع reverse
          if (item is _DateDivider) {
            return _DateChip(label: _dateLabel(item.date, context));
          } else if (item is ChatMessage) {
            return _ChatBubble(message: item, formatTime12: formatTime12);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  String _dateLabel(DateTime date, BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final d = DateTime(date.year, date.month, date.day);

    if (_sameDay(d, today)) return context.locale.translate("today") ?? 'اليوم';
    if (_sameDay(d, yesterday)) return context.locale.translate("yesterday") ?? 'أمس';
    return DateFormat('dd/MM/yyyy', context.locale.isEnLocale ? 'en' : 'ar').format(d);
  }

  bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.message, required this.formatTime12});
  final ChatMessage message;
  final String Function(DateTime) formatTime12;

  double _minMetaWidth(BuildContext context, String timeStr, bool isMe) {
    final timeStyle = TextStyle(
      fontSize: 11,
      color: isMe ? Colors.white70 : Colors.grey[600],
    );

    final tp = TextPainter(
      text: TextSpan(text: timeStr, style: timeStyle),
      maxLines: 1,
      textDirection: TextDirection.rtl,
    )..layout();

    final timeW = tp.width;
    const gap = 6.0;
    const iconW = 16.0;
    const horizontalPadding = 12.0;
    final metaRowW = isMe ? (timeW + gap + iconW) : timeW;
    return metaRowW + (horizontalPadding * 2) + 8.0;
  }

  @override
  Widget build(BuildContext context) {
    final isMe = message.isMe;

    final Color myBg = const Color(0xFF2B7BEA);
    final Color otherBg = Colors.white;
    final Color myFg = Colors.white;
    final Color otherFg = const Color(0xFF1F2937);

    final borderRadius = BorderRadius.only(
      topRight: const Radius.circular(16),
      topLeft: const Radius.circular(16),
      bottomLeft: Radius.circular(isMe ? 16 : 4),
      bottomRight: Radius.circular(isMe ? 4 : 16),
    );

    final sent = message.sentAt.toLocal();
    final timeStr = formatTime12(sent);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bubbleMax = constraints.maxWidth * 0.78;

          final minBubble = _minMetaWidth(
            context,
            timeStr,
            isMe,
          ).clamp(0.0, bubbleMax);

          return SizedBox(
            width: double.infinity,
            child: Align(
              alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: minBubble,
                  maxWidth: bubbleMax,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: isMe ? myBg : otherBg,
                    borderRadius: borderRadius,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 12,
                  ),
                  child: Column(
                    crossAxisAlignment: isMe
                        ? CrossAxisAlignment.end
                        : CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        message.text,
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          color: isMe ? myFg : otherFg,
                          height: 1.35,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: isMe
                            ? MainAxisAlignment.end
                            : MainAxisAlignment.start,
                        children: [
                          Text(
                            timeStr,
                            style: TextStyle(
                              fontSize: 11,
                              color: isMe ? Colors.white70 : Colors.grey[600],
                            ),
                          ),
                          if (isMe) ...[
                            const SizedBox(width: 6),
                            Icon(
                              message.isRead ? Icons.done_all : Icons.check,
                              size: 16,
                              color: message.isRead
                                  ? Colors.lightBlueAccent
                                  : Colors.white70,
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _MessageComposer extends StatelessWidget {
  const _MessageComposer({required this.controller, required this.onSend});

  final TextEditingController controller;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Color(0x1A000000),
              blurRadius: 8,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: TextField(
                  controller: controller,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => onSend(),
                  minLines: 1,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: context.locale.translate("write_message") ?? 'اكتب رسالة…',
                    filled: true,
                    fillColor: const Color(0xffF2F4F7),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            BlocBuilder<SendMessageCubit, SendMessageState>(
              builder: (context, state) {
                final isSending = state is SendMessageLoading;
                return Material(
                  color: const Color(0xFF2B7BEA),
                  borderRadius: BorderRadius.circular(14),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: isSending ? null : onSend,
                    child: SizedBox(
                      width: 48,
                      height: 44,
                      child: Center(
                        child: isSending
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.send, color: Colors.white),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
