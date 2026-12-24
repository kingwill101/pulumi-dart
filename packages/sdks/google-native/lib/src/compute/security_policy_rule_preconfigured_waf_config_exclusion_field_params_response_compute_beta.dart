// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsResponseComputeBeta({
  /// The match operator for the field.
  required final pulumi.Input<String> op,

  /// The value of the field.
  required final pulumi.Input<String> val,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'op': op, 'val': val};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      op: pulumi.decodeInput(map['op'], pulumi.decodeString),
      val: pulumi.decodeInput(map['val'], pulumi.decodeString),
    );
  }
}
