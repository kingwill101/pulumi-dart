// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message encapsulating the signature of the verified build.
class const BuildSignatureResponseContaineranalysisV1beta1({
  /// An ID for the key used to sign. This could be either an ID for the key stored in `public_key` (such as the ID or fingerprint for a PGP key, or the CN for a cert), or a reference to an external key (such as a reference to a key in Cloud Key Management Service).
  required final pulumi.Input<String> keyId,

  /// The type of the key, either stored in `public_key` or referenced in `key_id`.
  required final pulumi.Input<String> keyType,

  /// Public key of the builder which can be used to verify that the related findings are valid and unchanged. If `key_type` is empty, this defaults to PEM encoded public keys. This field may be empty if `key_id` references an external key. For Cloud Build based signatures, this is a PEM encoded public key. To verify the Cloud Build signature, place the contents of this field into a file (public.pem). The signature field is base64-decoded into its binary representation in signature.bin, and the provenance bytes from `BuildDetails` are base64-decoded into a binary representation in signed.bin. OpenSSL can then verify the signature: `openssl sha256 -verify public.pem -signature signature.bin signed.bin`
  required final pulumi.Input<String> publicKey,

  /// Signature of the related `BuildProvenance`. In JSON, this is base-64 encoded.
  required final pulumi.Input<String> signature,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyId': keyId,
      'keyType': keyType,
      'publicKey': publicKey,
      'signature': signature,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyId: pulumi.decodeInput(map['keyId'], pulumi.decodeString),
      keyType: pulumi.decodeInput(map['keyType'], pulumi.decodeString),
      publicKey: pulumi.decodeInput(map['publicKey'], pulumi.decodeString),
      signature: pulumi.decodeInput(map['signature'], pulumi.decodeString),
    );
  }
}
