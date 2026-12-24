// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A public key in the PkixPublicKey format (see https://tools.ietf.org/html/rfc5280#section-4.1.2.7 for details). Public keys of this type are typically textually encoded using the PEM format.
class const PkixPublicKeyResponseBinaryauthorizationV1beta1({
  /// A PEM-encoded public key, as described in https://tools.ietf.org/html/rfc7468#section-13
  required final pulumi.Input<String> publicKeyPem,

  /// The signature algorithm used to verify a message against a signature using this key. These signature algorithm must match the structure and any object identifiers encoded in `public_key_pem` (i.e. this algorithm must match that of the public key).
  required final pulumi.Input<String> signatureAlgorithm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicKeyPem': publicKeyPem,
      'signatureAlgorithm': signatureAlgorithm,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicKeyPem: pulumi.decodeInput(
        map['publicKeyPem'],
        pulumi.decodeString,
      ),
      signatureAlgorithm: pulumi.decodeInput(
        map['signatureAlgorithm'],
        pulumi.decodeString,
      ),
    );
  }
}
