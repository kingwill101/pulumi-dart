// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRateLimitMatchHeader({
  /// The name of the response header to match.
  required final pulumi.Input<String> name,

  /// The operator used when matching: `eq` means "equal" and `ne` means "not equal".
  /// Available values: "eq", "ne".
  required final pulumi.Input<String> op,

  /// The value of the response header, which must match exactly.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'op': op, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      op: pulumi.decodeInput(map['op'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
