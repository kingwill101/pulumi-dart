// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNodeGroupTaint({
  /// The effect of the taint.
  required final pulumi.Input<String> effect,

  /// The key of the taint.
  required final pulumi.Input<String> key,

  /// The value of the taint.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'effect': effect, 'key': key, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effect: pulumi.decodeInput(map['effect'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
