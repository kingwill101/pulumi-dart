// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// User property.
class const UserPropertyResponse({
  /// User property name.
  required final pulumi.Input<String> name,

  /// User property value. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], (value) => value),
    );
  }
}
