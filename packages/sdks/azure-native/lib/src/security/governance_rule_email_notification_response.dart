// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The governance email weekly notification configuration
class const GovernanceRuleEmailNotificationResponse({
  /// Defines whether manager email notifications are disabled
  final pulumi.Input<bool?>? disableManagerEmailNotification,

  /// Defines whether owner email notifications are disabled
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
