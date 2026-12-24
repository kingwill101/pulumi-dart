// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A KeyId identifies a specific public key, usually by hashing the public key.
class const KeyIdResponse({
  /// Optional. The value of this KeyId encoded in lowercase hexadecimal. This is most likely the 160 bit SHA-1 hash of the public key.
  required final pulumi.Input<String> keyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyId': keyId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(keyId: pulumi.decodeInput(map['keyId'], pulumi.decodeString));
  }
}
