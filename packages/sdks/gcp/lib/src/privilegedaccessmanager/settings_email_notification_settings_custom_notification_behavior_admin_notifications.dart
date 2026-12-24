// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SettingsEmailNotificationSettingsCustomNotificationBehaviorAdminNotifications({
  /// Notification mode for grant activated.
  /// Possible values are: `NOTIFICATION_MODE_UNSPECIFIED`, `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? grantActivated,

  /// Notification mode for grant activation failed.
  /// Possible values are: `NOTIFICATION_MODE_UNSPECIFIED`, `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? grantActivationFailed,

  /// Notification mode for grant ended.
  /// Possible values are: `NOTIFICATION_MODE_UNSPECIFIED`, `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? grantEnded,

  /// Notification mode for grant externally modified.
  /// Possible values are: `NOTIFICATION_MODE_UNSPECIFIED`, `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? grantExternallyModified,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grantActivated': ?grantActivated,
      'grantActivationFailed': ?grantActivationFailed,
      'grantEnded': ?grantEnded,
      'grantExternallyModified': ?grantExternallyModified,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grantActivated: pulumi.decodeOptionalInput(
        map['grantActivated'],
        pulumi.decodeString,
      ),
      grantActivationFailed: pulumi.decodeOptionalInput(
        map['grantActivationFailed'],
        pulumi.decodeString,
      ),
      grantEnded: pulumi.decodeOptionalInput(
        map['grantEnded'],
        pulumi.decodeString,
      ),
      grantExternallyModified: pulumi.decodeOptionalInput(
        map['grantExternallyModified'],
        pulumi.decodeString,
      ),
    );
  }
}
