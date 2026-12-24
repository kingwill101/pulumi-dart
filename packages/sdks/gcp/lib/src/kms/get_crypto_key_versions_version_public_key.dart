// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCryptoKeyVersionsVersionPublicKey({
  /// The CryptoKeyVersionAlgorithm that this CryptoKeyVersion supports.
  required final pulumi.Input<String> algorithm,

  /// The public key, encoded in PEM format. For more information, see the RFC 7468 sections for General Considerations and Textual Encoding of Subject Public Key Info.
  required final pulumi.Input<String> pem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'algorithm': algorithm, 'pem': pem};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeInput(map['algorithm'], pulumi.decodeString),
      pem: pulumi.decodeInput(map['pem'], pulumi.decodeString),
    );
  }
}
