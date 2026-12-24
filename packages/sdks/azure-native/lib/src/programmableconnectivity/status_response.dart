// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description of the current status of the OperatorApiConnection resource.
class const StatusResponse({
  /// Explanation of the current state of the OperatorApiConnection resource.
  final pulumi.Input<String?>? reason,

  /// Current state of the OperatorApiConnection resource.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'reason': ?reason, 'state': ?state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
