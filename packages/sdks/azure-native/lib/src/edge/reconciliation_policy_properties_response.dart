// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a ReconciliationPolicy
class const ReconciliationPolicyPropertiesResponse({
  /// Policy interval
  required final pulumi.Input<String> interval,

  /// The state of the ReconciliationPolicy
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'interval': interval, 'state': state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
