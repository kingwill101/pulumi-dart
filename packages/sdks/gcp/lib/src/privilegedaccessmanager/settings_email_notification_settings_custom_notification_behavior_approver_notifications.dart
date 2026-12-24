// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SettingsEmailNotificationSettingsCustomNotificationBehaviorApproverNotifications({
  /// Notification mode for pending approval.
  /// Possible values are: `NOTIFICATION_MODE_UNSPECIFIED`, `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? pendingApproval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pendingApproval': ?pendingApproval};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pendingApproval: pulumi.decodeOptionalInput(
        map['pendingApproval'],
        pulumi.decodeString,
      ),
    );
  }
}
