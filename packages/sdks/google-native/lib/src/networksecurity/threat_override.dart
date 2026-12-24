// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'threat_override_action.dart';

/// Defines what action to take for a specific threat_id match.
class const ThreatOverride({
  /// Threat action override. For some threat types, only a subset of actions applies.
  required final pulumi.Input<ThreatOverrideAction> action,

  /// Vendor-specific ID of a threat to override.
  required final pulumi.Input<String> threatId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': pulumi.Input.mapInputValue<ThreatOverrideAction, String>(
        action,
        (value) => value.wireValue,
      ),
      'threatId': threatId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeEnumInput(
        map['action'],
        ThreatOverrideAction.fromValue,
      ),
      threatId: pulumi.decodeInput(map['threatId'], pulumi.decodeString),
    );
  }
}
