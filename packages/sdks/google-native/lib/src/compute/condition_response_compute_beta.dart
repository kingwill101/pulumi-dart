// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This is deprecated and has no effect. Do not use.
class const ConditionResponseComputeBeta({
  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<String> iam,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<String> op,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<String> svc,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<String> sys,

  /// This is deprecated and has no effect. Do not use.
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
