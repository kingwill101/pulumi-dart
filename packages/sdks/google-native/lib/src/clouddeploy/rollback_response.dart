// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Rolls back a `Rollout`.
class const RollbackResponse({
  /// Optional. The starting phase ID for the `Rollout`. If unspecified, the `Rollout` will start in the stable phase.
  required final pulumi.Input<String> destinationPhase,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'destinationPhase': destinationPhase};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationPhase: pulumi.decodeInput(
        map['destinationPhase'],
        pulumi.decodeString,
      ),
    );
  }
}
