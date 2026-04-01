import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fotmob_clone/config/app_config.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

class SocketClient {
  SocketClient() {
    _socket = io.io(
      '${AppConfig.wsBaseUrl}/live',
      io.OptionBuilder()
          .setTransports(['websocket'])
          .disableAutoConnect()
          .build(),
    );
    _setupListeners();
  }

  late final io.Socket _socket;
  final StreamController<Map<String, dynamic>> _matchEventController =
      StreamController.broadcast();
  final StreamController<String> _matchFinishedController =
      StreamController.broadcast();

  Stream<Map<String, dynamic>> get matchEvents => _matchEventController.stream;
  Stream<String> get matchFinished => _matchFinishedController.stream;

  bool get isConnected => _socket.connected;

  void connect() {
    if (!_socket.connected) {
      _socket.connect();
    }
  }

  void disconnect() {
    _socket.disconnect();
  }

  void subscribeToMatch(String matchId) {
    connect();
    _socket.emit('subscribe', {'matchId': matchId});
    if (kDebugMode) {
      debugPrint('[SocketClient] subscribed to match $matchId');
    }
  }

  void unsubscribeFromMatch(String matchId) {
    _socket.emit('unsubscribe', {'matchId': matchId});
    if (kDebugMode) {
      debugPrint('[SocketClient] unsubscribed from match $matchId');
    }
  }

  void _setupListeners() {
    _socket
      ..onConnect((_) {
        if (kDebugMode) debugPrint('[SocketClient] connected');
      })
      ..onDisconnect((_) {
        if (kDebugMode) debugPrint('[SocketClient] disconnected');
      })
      ..onConnectError((data) {
        if (kDebugMode) debugPrint('[SocketClient] connect error: $data');
      })
      ..on('matchEvent', (data) {
        if (data is Map<String, dynamic>) {
          _matchEventController.add(data);
        }
      })
      ..on('matchFinished', (data) {
        if (data is Map<String, dynamic>) {
          final matchId = data['matchId'] as String?;
          if (matchId != null) _matchFinishedController.add(matchId);
        }
      });
  }

  void dispose() {
    _socket.dispose();
    _matchEventController.close();
    _matchFinishedController.close();
  }
}
