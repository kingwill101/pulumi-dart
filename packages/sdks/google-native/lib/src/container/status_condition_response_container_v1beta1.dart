// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// StatusCondition describes why a cluster or a node pool has a certain status (e.g., ERROR or DEGRADED).
class const StatusConditionResponseContainerV1beta1({
  /// Canonical code of the condition.
  required final pulumi.Input<String> canonicalCode,

  /// Machine-friendly representation of the condition Deprecated. Use canonical_code instead.
  required final pulumi.Input<String> code,

  /// Human-friendly representation of the condition
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canonicalCode': canonicalCode,
      'code': code,
      'message': message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canonicalCode: pulumi.decodeInput(
        map['canonicalCode'],
        pulumi.decodeString,
      ),
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}
