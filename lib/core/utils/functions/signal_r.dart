import 'dart:async';

import 'package:signalr_core/signalr_core.dart';

typedef ReceiveMessageHandler = void Function(List<Object?> args);

class ChatHubService {
  final String hubUrl; // مثال: https://gahez.runasp.net/chatHub
  late final HubConnection _connection;

  bool get isConnected => _connection.state == HubConnectionState.connected;

  ChatHubService({required this.hubUrl}) {
    final options = HttpConnectionOptions(
      transport: HttpTransportType.webSockets,
      skipNegotiation: true,
    );

    _connection = HubConnectionBuilder()
        .withUrl(hubUrl, options)
        .withAutomaticReconnect()
        .build();

    _connection.serverTimeoutInMilliseconds = 30 * 1000;
    _connection.keepAliveIntervalInMilliseconds = 15 * 1000;
  }

  /// الاستماع لحدث استقبال الرسائل
  void onReceiveMessage(ReceiveMessageHandler handler) {
    _connection.on('ReceiveMessage', (args) => handler(args ?? const []));
    // احتياطي في حالة الخطأ الإملائي بالسيرفر
    _connection.on('RecieveMeaages', (args) => handler(args ?? const []));
    // print ('onReceiveMessage');
  }

  /// الاتصال بالسيرفر
  Future<void> connect() async {
    if (isConnected) return;
    await _connection.start();
  }

  /// الانضمام للمحادثة
  Future<void> joinConversation(String conversationId) async {
    await _connection.invoke('JoinConversation', args: [conversationId]);
  } 

  /// قطع الاتصال
  Future<void> disconnect() async {
    if (_connection.state != HubConnectionState.disconnected) {
      await _connection.stop();
    }
  }

  Future<void> dispose() => disconnect();
}
