// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityProfileWildfireAnalysisProfileWildfireThreatOverride({
  /// Threat action override.
  /// Possible values are: `WILDFIRE_DEFAULT_ACTION`, `WILDFIRE_ALLOW`.
  required final pulumi.Input<String> action,

  /// Vendor-specific ID of a threat to override.
  required final pulumi.Input<String> threatId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': action, 'threatId': threatId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      threatId: pulumi.decodeInput(map['threatId'], pulumi.decodeString),
    );
  }
}
