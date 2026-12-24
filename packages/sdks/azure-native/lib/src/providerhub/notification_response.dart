// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NotificationResponse({
  /// The notification type.
  final pulumi.Input<String?>? notificationType,

  /// Whether notifications should be skipped.
  final pulumi.Input<String?>? skipNotifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notificationType': ?notificationType,
      'skipNotifications': ?skipNotifications,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notificationType: pulumi.decodeOptionalInput(
        map['notificationType'],
        pulumi.decodeString,
      ),
      skipNotifications: pulumi.decodeOptionalInput(
        map['skipNotifications'],
        pulumi.decodeString,
      ),
    );
  }
}
