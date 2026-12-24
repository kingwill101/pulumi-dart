// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_string_type.dart';

/// Database connection string value to type pair.
class const ConnStringValueTypePair({
  /// Type of database.
  required final pulumi.Input<ConnectionStringType> type,

  /// Value of pair.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': pulumi.Input.mapInputValue<ConnectionStringType, String>(
        type,
        (value) => value.wireValue,
      ),
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeEnumInput(map['type'], ConnectionStringType.fromValue),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
