// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VMwareNodePoolConfigTaint({
  /// Available taint effects.
  /// Possible values are: `EFFECT_UNSPECIFIED`, `NO_SCHEDULE`, `PREFER_NO_SCHEDULE`, `NO_EXECUTE`.
  final pulumi.Input<String?>? effect,

  /// Key associated with the effect.
  required final pulumi.Input<String> key,

  /// Value associated with the effect.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'effect': ?effect, 'key': key, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effect: pulumi.decodeOptionalInput(map['effect'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
