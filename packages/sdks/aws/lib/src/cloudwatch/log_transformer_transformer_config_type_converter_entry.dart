// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LogTransformerTransformerConfigTypeConverterEntry({
  /// Specifies the key with the value that will be converted to a different type.
  required final pulumi.Input<String> key,

  /// Specifies the type to convert the field value to. Allowed values are: `integer`, `double`, `string` and `boolean`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': key, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
