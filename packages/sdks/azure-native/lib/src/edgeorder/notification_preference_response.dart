// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Notification preference for a job stage.
class const NotificationPreferenceResponse({
  /// Notification is required or not.
  required final pulumi.Input<bool> sendNotification,

  /// Name of the stage.
  required final pulumi.Input<String> stageName,
}) {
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
      stageName: pulumi.decodeInput(map['stageName'], pulumi.decodeString),
    );
  }
}
