// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceStatusCondition({
  /// Human readable message indicating details about the current status.
  required final pulumi.Input<String> message,

  /// One-word CamelCase reason for the condition's current status.
  required final pulumi.Input<String> reason,

  /// Status of the condition, one of True, False, Unknown.
  required final pulumi.Input<String> status,

  /// Type of domain mapping condition.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'message': message,
      'reason': reason,
      'status': status,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      reason: pulumi.decodeInput(map['reason'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
