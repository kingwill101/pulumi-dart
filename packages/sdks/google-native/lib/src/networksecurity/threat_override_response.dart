// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines what action to take for a specific threat_id match.
class const ThreatOverrideResponse({
  /// Threat action override. For some threat types, only a subset of actions applies.
  required final pulumi.Input<String> action,

  /// Vendor-specific ID of a threat to override.
  required final pulumi.Input<String> threatId,

  /// Type of the threat (read only).
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'threatId': threatId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      threatId: pulumi.decodeInput(map['threatId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
