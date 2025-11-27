import 'dart:io';
import 'dart:math';
import 'package:flutter/services.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

class MQTTService {
  late MqttServerClient client;

  Future<void> connect() async {
    const server = 'z661c76b.ala.asia-southeast1.emqxsl.com';
    const port = 8883;
    const username = 'Enden';
    const password = 'R@ndoml1';

    // Generate unique client ID dengan timestamp
    final clientId = 'flutter_${DateTime.now().millisecondsSinceEpoch}';

    try {
      final sc = SecurityContext.defaultContext;

      print('Loading certificate...');
      final data = await rootBundle.load('assets/emqxsl-ca.crt');
      sc.setTrustedCertificatesBytes(data.buffer.asUint8List());
      print('Certificate loaded successfully');

      client = MqttServerClient.withPort(server, clientId, port);
      client.securityContext = sc;
      client.secure = true;
      client.setProtocolV311();

      // Perpanjang timeout jadi lebih lama
      client.connectTimeoutPeriod = 10000; // 10 detik
      client.keepAlivePeriod = 60;
      client.autoReconnect = true;
      client.logging(on: true);

      final connMessage = MqttConnectMessage()
          .withClientIdentifier(clientId)
          .authenticateAs(username, password)
          .startClean();

      client.connectionMessage = connMessage;

      print('Connecting to $server:$port...');
      print('Client ID: $clientId');
      print('Username: $username');

      await client.connect();

      if (client.connectionStatus!.state == MqttConnectionState.connected) {
        print('✅ CONNECTED SUCCESSFULLY!');
        print('Connection status: ${client.connectionStatus}');
      } else {
        print('❌ Connection failed');
        print('Status: ${client.connectionStatus}');
        print('Return code: ${client.connectionStatus!.returnCode}');
        client.disconnect();
        return;
      }

      // Listen to messages
      client.updates!.listen((List<MqttReceivedMessage<MqttMessage>> event) {
        final MqttPublishMessage recMess =
            event[0].payload as MqttPublishMessage;
        final message =
            MqttPublishPayload.bytesToStringAsString(recMess.payload.message);

        print("📩 Received on topic: ${event[0].topic}");
        print("Message: $message");
      });

      client.onDisconnected = () {
        print('⚠️ Disconnected from broker');
      };

      client.onConnected = () {
        print('🎉 OnConnected callback');
      };
    } on NoConnectionException catch (e) {
      print('❌ NoConnectionException: $e');
      print(
          '⚠️ Kemungkinan: Username/Password salah atau server reject koneksi');
    } catch (e) {
      print('❌ MQTT Connection Error: $e');
      client.disconnect();
      rethrow;
    }
  }

  void publish(String topic, String message) {
    if (client.connectionStatus?.state == MqttConnectionState.connected) {
      final builder = MqttClientPayloadBuilder();
      builder.addString(message);
      client.publishMessage(topic, MqttQos.atLeastOnce, builder.payload!);
      print('📤 Published to $topic: $message');
    } else {
      print('❌ Cannot publish - not connected');
      print('Current status: ${client.connectionStatus}');
    }
  }

  void subscribe(String topic) {
    if (client.connectionStatus?.state == MqttConnectionState.connected) {
      client.subscribe(topic, MqttQos.atLeastOnce);
      print('✅ Subscribed to $topic');
    } else {
      print('❌ Cannot subscribe - not connected');
    }
  }

  void disconnect() {
    client.disconnect();
  }
}
