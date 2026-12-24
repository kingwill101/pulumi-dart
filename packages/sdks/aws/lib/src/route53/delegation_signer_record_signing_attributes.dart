// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DelegationSignerRecordSigningAttributes({
  /// Algorithm which was used to generate the digest from the public key.
  required final pulumi.Input<int> algorithm,

  /// Defines the type of key. It can be either a KSK (key-signing-key, value `257`) or ZSK (zone-signing-key, value `256`).
  required final pulumi.Input<int> flags,

  /// The base64-encoded public key part of the key pair that is passed to the registry.
  required final pulumi.Input<String> publicKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': algorithm,
      'flags': flags,
      'publicKey': publicKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeInput(map['algorithm'], pulumi.decodeInt),
      flags: pulumi.decodeInput(map['flags'], pulumi.decodeInt),
      publicKey: pulumi.decodeInput(map['publicKey'], pulumi.decodeString),
    );
  }
}
