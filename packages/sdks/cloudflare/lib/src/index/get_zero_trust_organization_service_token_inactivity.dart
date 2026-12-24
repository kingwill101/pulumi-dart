// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustOrganizationServiceTokenInactivity({
  /// The action applied to an inactive service token.
  /// Available values: "disable", "delete".
  required final pulumi.Input<String> action,

  /// Whether automatic enforcement for inactive service tokens is enabled.
  required final pulumi.Input<bool> enabled,

  /// The number of days a service token must be inactive before the configured action is applied.
  required final pulumi.Input<int> inactivityThresholdDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'enabled': enabled,
      'inactivityThresholdDays': inactivityThresholdDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      inactivityThresholdDays: pulumi.decodeInput(
        map['inactivityThresholdDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
