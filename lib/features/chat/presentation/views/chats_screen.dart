import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
import 'package:hive/hive.dart';

import '../../../../core/utils/constants.dart';
import '../../../../core/utils/functions/chat_time_formatter.dart';
import '../../../../core/utils/network/api/network_api.dart';
import '../../../home/domain/entity/current_user_entity.dart';
import '../managers/conversations/conversations_cubit.dart';

class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  String _userId = '';

  @override
  void initState() {
    super.initState();
    final box = Hive.box<CurrentUserEntity>(kCurrentUserBox);
    _userId = box.get(kCurrentUserBox)?.id ?? '';
    // ننده مرة واحدة بعد أول فريم
    Future.microtask(() {
      if (mounted) {
        context.read<ConversationsCubit>().getConversations(_userId);
      }
    });
  }

  Future<void> _onRefresh() async {
    await context.read<ConversationsCubit>().getConversations(_userId);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<ConversationsCubit, ConversationsState>(
        builder: (context, state) {
          if (state is ConversationsLoading) {
            return const Center(
              child: CircularProgressIndicator(color: kPrimaryColor),
            );
          }

          if (state is ConversationsSuccessful) {
            final conversations =
                state.conversations.data?.conversations ?? const [];

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Text(
                    context.locale.translate('chats') ?? 'الدردشات',
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: RefreshIndicator(
                      color: kPrimaryColor,
                      onRefresh: _onRefresh,
                      child: conversations.isEmpty
                          ? ListView(
                              physics: const AlwaysScrollableScrollPhysics(),
                              children: [
                                const SizedBox(height: 120),
                                Center(
                                  child: Text(
                                    context.locale.translate('no_chats') ??
                                        'لا يوجد دردشات',
                                  ),
                                ),
                              ],
                            )
                          : ListView.builder(
                              physics: const AlwaysScrollableScrollPhysics(),
                              itemCount: conversations.length,
                              itemBuilder: (context, index) {
                                final conv = conversations[index];
                                final other = conv.otherUser;

                                final avatarUrl =
                                    (other?.avatarUrl?.isNotEmpty ?? false)
                                    ? Api.baseImageUrl + other!.avatarUrl!
                                    : null;

                                // lastMessage قد تكون null أو Map
                                String lastMessagePreview =
                                    context.locale.translate(
                                      'start_conversation',
                                    ) ??
                                    'Start a conversation';
                                final lm = conv.lastMessage;
                                if (lm is Map && lm['content'] != null) {
                                  lastMessagePreview = lm['content'].toString();
                                }

                                // الوقت
                                final lastAtIso =
                                    conv.lastMessageAt?.toString() ?? '';
                                final lastTime = lastAtIso.isNotEmpty
                                    ? formatChatTime(lastAtIso)
                                    : '';

                                return ListTile(
                                  onTap: () async {
                                    final changed = await Navigator.pushNamed(
                                      context,
                                      kChatDetailsRoute,
                                      arguments: {
                                        "conversationId": conv.id,
                                        "otherUserName": other?.fullName ?? '',
                                      },
                                    );

                                    // رجع true يعني حصل تغيير (مثلاً بعت رسالة) → حدّث اللستة
                                    if (changed == true && mounted) {
                                      await context
                                          .read<ConversationsCubit>()
                                          .getConversations(_userId);
                                    }
                                  },

                                  contentPadding: EdgeInsets.zero,
                                  leading: CircleAvatar(
                                    radius: 30,
                                    backgroundImage: avatarUrl != null
                                        ? NetworkImage(avatarUrl)
                                        : null,
                                    backgroundColor: avatarUrl == null
                                        ? kPrimaryColor.withOpacity(0.5)
                                        : null,
                                    child: avatarUrl == null
                                        ? const Icon(
                                            Icons.person,
                                            color: Colors.white,
                                          )
                                        : null,
                                  ),
                                  title: Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            other?.fullName ?? context.locale.translate('no_name') ?? '—',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              color: Color(0xFF3D7E80),
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Text(
                                          lastTime,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            color: Colors.black,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  subtitle: Text(
                                    lastMessagePreview,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Color(0xFF100F0F),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      height: 1.43,
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ),
                ],
              ),
            );
          }

          // Failed or any other state
          return Center(
            child: Text(
              context.locale.translate("failed_load_conversations") ??
                  "Failed to load conversations, please try again",
            ),
          );
        },
      ),
    );
  }
}
