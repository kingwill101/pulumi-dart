// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A PublicKey describes a public key.
class const PublicKeyResponse({
  /// The format of the public key.
  required final pulumi.Input<String> format,

  /// A public key. The padding and encoding must match with the `KeyFormat` value specified for the `format` field.
  required final pulumi.Input<String> key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'format': format, 'key': key};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
    );
  }
}
