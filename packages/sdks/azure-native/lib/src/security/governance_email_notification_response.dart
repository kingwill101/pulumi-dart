// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The governance email weekly notification configuration.
class const GovernanceEmailNotificationResponse({
  /// Exclude manager from weekly email notification.
  final pulumi.Input<bool?>? disableManagerEmailNotification,

  /// Exclude  owner from weekly email notification.
  final pulumi.Input<bool?>? disableOwnerEmailNotification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableManagerEmailNotification': ?disableManagerEmailNotification,
      'disableOwnerEmailNotification': ?disableOwnerEmailNotification,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableManagerEmailNotification: pulumi.decodeOptionalInput(
        map['disableManagerEmailNotification'],
        pulumi.decodeBool,
      ),
      disableOwnerEmailNotification: pulumi.decodeOptionalInput(
        map['disableOwnerEmailNotification'],
        pulumi.decodeBool,
      ),
    );
  }
}
