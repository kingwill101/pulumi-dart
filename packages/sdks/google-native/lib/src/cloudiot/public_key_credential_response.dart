// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A public key format and data.
class const PublicKeyCredentialResponse({
  /// The format of the key.
  required final pulumi.Input<String> format,

  /// The key data.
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
