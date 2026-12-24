// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A condition to be met.
class const ConditionResponseGameservicesV1beta({
  /// Trusted attributes supplied by the IAM system.
  required final pulumi.Input<String> iam,

  /// An operator to apply the subject with.
  required final pulumi.Input<String> op,

  /// Trusted attributes discharged by the service.
  required final pulumi.Input<String> svc,

  /// Trusted attributes supplied by any service that owns resources and uses the IAM system for access control.
  required final pulumi.Input<String> sys,

  /// The objects of the condition.
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iam': iam,
      'op': op,
      'svc': svc,
      'sys': sys,
      'values': values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iam: pulumi.decodeInput(map['iam'], pulumi.decodeString),
      op: pulumi.decodeInput(map['op'], pulumi.decodeString),
      svc: pulumi.decodeInput(map['svc'], pulumi.decodeString),
      sys: pulumi.decodeInput(map['sys'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
