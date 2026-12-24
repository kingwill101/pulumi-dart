// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SafetyLeverStateState({
  /// Reason for the current status of the safety lever.
  required final pulumi.Input<String> reason,

  /// Status of the safety lever. Valid values: `engaged`, `disengaged`. Engaging the lever immediately stops all running experiments in the account and Region, and prevents new ones from starting.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'reason': reason, 'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reason: pulumi.decodeInput(map['reason'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
