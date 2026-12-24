// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'public_key_format.dart';

/// A PublicKey describes a public key.
class const PublicKey({
  /// The format of the public key.
  required final pulumi.Input<PublicKeyFormat> format,

  /// A public key. The padding and encoding must match with the `KeyFormat` value specified for the `format` field.
  required final pulumi.Input<String> key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'format': pulumi.Input.mapInputValue<PublicKeyFormat, String>(
        format,
        (value) => value.wireValue,
      ),
      'key': key,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeEnumInput(map['format'], PublicKeyFormat.fromValue),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
    );
  }
}
