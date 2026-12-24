// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SocketIO settings for the resource
class const WebPubSubSocketIOSettingsResponse({
  /// The service mode of Web PubSub for Socket.IO. Values allowed:
  /// "Default": have your own backend Socket.IO server
  /// "Serverless": your application doesn't have a backend server
  final pulumi.Input<String?>? serviceMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serviceMode': ?serviceMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceMode: pulumi.decodeOptionalInput(
        map['serviceMode'],
        pulumi.decodeString,
      ),
    );
  }
}
