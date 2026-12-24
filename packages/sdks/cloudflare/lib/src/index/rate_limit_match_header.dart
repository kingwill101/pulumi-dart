// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RateLimitMatchHeader({
  /// The name of the response header to match.
  final pulumi.Input<String?>? name,

  /// The operator used when matching: `eq` means "equal" and `ne` means "not equal".
  /// Available values: "eq", "ne".
  final pulumi.Input<String?>? op,

  /// The value of the response header, which must match exactly.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'op': ?op, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      op: pulumi.decodeOptionalInput(map['op'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
