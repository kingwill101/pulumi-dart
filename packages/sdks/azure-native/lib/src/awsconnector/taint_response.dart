// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Taint
class const TaintResponse({
  /// Property effect
  final pulumi.Input<String?>? effect,

  /// Property key
  final pulumi.Input<String?>? key,

  /// Property value
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'effect': ?effect, 'key': ?key, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effect: pulumi.decodeOptionalInput(map['effect'], pulumi.decodeString),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
