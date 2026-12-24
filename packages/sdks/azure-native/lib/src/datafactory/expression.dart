// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure Data Factory expression definition.
class const Expression({
  /// Expression type.
  required final pulumi.Input<dynamic> type,

  /// Expression value.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': type, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(map['type'], (value) => value),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
