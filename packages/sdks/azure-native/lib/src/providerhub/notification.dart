// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const Notification({
  /// The notification type.
  final pulumi.Input<dynamic>? notificationType,

  /// Whether notifications should be skipped.
  final pulumi.Input<dynamic>? skipNotifications,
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
        (value) => value,
      ),
      skipNotifications: pulumi.decodeOptionalInput(
        map['skipNotifications'],
        (value) => value,
      ),
    );
  }
}
