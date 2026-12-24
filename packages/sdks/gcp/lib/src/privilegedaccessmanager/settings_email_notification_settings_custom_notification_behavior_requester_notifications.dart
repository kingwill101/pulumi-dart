// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SettingsEmailNotificationSettingsCustomNotificationBehaviorRequesterNotifications({
  /// Notification mode for entitlement assigned.
  /// Possible values are: `NOTIFICATION_MODE_UNSPECIFIED`, `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? entitlementAssigned,

  /// Notification mode for grant activated.
  /// Possible values are: `NOTIFICATION_MODE_UNSPECIFIED`, `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? grantActivated,

  /// Notification mode for grant activation failed.
  /// Possible values are: `NOTIFICATION_MODE_UNSPECIFIED`, `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? grantActivationFailed,

  /// Notification mode for grant denied.
  /// Possible values are: `NOTIFICATION_MODE_UNSPECIFIED`, `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? grantDenied,

  /// Notification mode for grant ended.
  /// Possible values are: `NOTIFICATION_MODE_UNSPECIFIED`, `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? grantEnded,

  /// Notification mode for grant expired.
  /// Possible values are: `NOTIFICATION_MODE_UNSPECIFIED`, `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? grantExpired,

  /// Notification mode for grant externally modified.
  /// Possible values are: `NOTIFICATION_MODE_UNSPECIFIED`, `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? grantExternallyModified,

  /// Notification mode for grant revoked.
  /// Possible values are: `NOTIFICATION_MODE_UNSPECIFIED`, `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? grantRevoked,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entitlementAssigned': ?entitlementAssigned,
      'grantActivated': ?grantActivated,
      'grantActivationFailed': ?grantActivationFailed,
      'grantDenied': ?grantDenied,
      'grantEnded': ?grantEnded,
      'grantExpired': ?grantExpired,
      'grantExternallyModified': ?grantExternallyModified,
      'grantRevoked': ?grantRevoked,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entitlementAssigned: pulumi.decodeOptionalInput(
        map['entitlementAssigned'],
        pulumi.decodeString,
      ),
      grantActivated: pulumi.decodeOptionalInput(
        map['grantActivated'],
        pulumi.decodeString,
      ),
      grantActivationFailed: pulumi.decodeOptionalInput(
        map['grantActivationFailed'],
        pulumi.decodeString,
      ),
      grantDenied: pulumi.decodeOptionalInput(
        map['grantDenied'],
        pulumi.decodeString,
      ),
      grantEnded: pulumi.decodeOptionalInput(
        map['grantEnded'],
        pulumi.decodeString,
      ),
      grantExpired: pulumi.decodeOptionalInput(
        map['grantExpired'],
        pulumi.decodeString,
      ),
      grantExternallyModified: pulumi.decodeOptionalInput(
        map['grantExternallyModified'],
        pulumi.decodeString,
      ),
      grantRevoked: pulumi.decodeOptionalInput(
        map['grantRevoked'],
        pulumi.decodeString,
      ),
    );
  }
}
