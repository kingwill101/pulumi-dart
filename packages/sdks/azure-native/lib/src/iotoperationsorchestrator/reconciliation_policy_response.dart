// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Reconciliation Policy.
class const ReconciliationPolicyResponse({
  /// Policy interval.
  final pulumi.Input<String?>? interval,

  /// Policy type
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'interval': ?interval, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interval: pulumi.decodeOptionalInput(
        map['interval'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
