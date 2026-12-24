// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kms_get_kmssecret_ciphertext_get_kmssecret_ciphertext_args_doc}
/// Arguments for getKMSSecretCiphertext.
/// {@endtemplate}
/// {@macro pulumi_kms_get_kmssecret_ciphertext_get_kmssecret_ciphertext_args_doc}
class const GetKMSSecretCiphertextArgs({
  /// The id of the CryptoKey that will be used to
  /// encrypt the provided plaintext. This is represented by the format
  /// `{projectId}/{location}/{keyRingName}/{cryptoKeyName}`.
  required final pulumi.Input<String> cryptoKey,

  /// The plaintext to be encrypted
  required final pulumi.Input<String> plaintext,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cryptoKey': cryptoKey, 'plaintext': plaintext};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cryptoKey: pulumi.decodeInput(map['cryptoKey'], pulumi.decodeString),
      plaintext: pulumi.decodeInput(map['plaintext'], pulumi.decodeString),
    );
  }
}
