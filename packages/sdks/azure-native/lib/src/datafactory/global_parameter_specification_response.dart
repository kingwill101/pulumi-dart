// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of a single parameter for an entity.
class const GlobalParameterSpecificationResponse({
  /// Global Parameter type.
  required final pulumi.Input<String> type,

  /// Value of parameter.
  required final pulumi.Input<dynamic> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': type, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], (value) => value),
    );
  }
}
