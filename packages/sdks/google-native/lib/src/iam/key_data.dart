// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_data_key_spec.dart';

/// Represents a public key data along with its format.
class const KeyData({
  /// The specifications for the key.
  required final pulumi.Input<KeyDataKeySpec> keySpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keySpec': pulumi.Input.mapInputValue<KeyDataKeySpec, String>(
        keySpec,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keySpec: pulumi.decodeEnumInput(map['keySpec'], KeyDataKeySpec.fromValue),
    );
  }
}
