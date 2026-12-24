// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hash_type.dart';

/// Container message for hash values.
class const Hash({
  /// The type of hash that was performed.
  final pulumi.Input<HashType?>? type,

  /// The hash value.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': ?pulumi.Input.mapOptionalInputValue<HashType, String>(
        type,
        (value) => value.wireValue,
      ),
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeEnumOptionalInput(map['type'], HashType.fromValue),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
