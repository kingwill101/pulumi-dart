// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Notification preference for a job stage.
class NotificationPreference {
  /// Notification is required or not.
  final pulumi.Input<bool> sendNotification;

  /// Name of the stage.
  final pulumi.Input<dynamic> stageName;

  /// Creates a new [NotificationPreference].
  /// [sendNotification] Notification is required or not.
  /// [stageName] Name of the stage.
  new({pulumi.Input<bool>? sendNotification, required this.stageName})
    : sendNotification = sendNotification ?? pulumi.Input.fromValue(true);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sendNotification': sendNotification,
      'stageName': stageName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sendNotification: pulumi.decodeInput(
        map['sendNotification'],
        pulumi.decodeBool,
      ),
      stageName: pulumi.decodeInput(map['stageName'], (value) => value),
    );
  }
}
