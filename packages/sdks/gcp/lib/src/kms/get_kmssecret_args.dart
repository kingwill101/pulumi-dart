// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kms_get_kmssecret_get_kmssecret_args_doc}
/// Arguments for getKMSSecret.
/// {@endtemplate}
/// {@macro pulumi_kms_get_kmssecret_get_kmssecret_args_doc}
class const GetKMSSecretArgs({
  /// The [additional authenticated data](https://cloud.google.com/kms/docs/additional-authenticated-data) used for integrity checks during encryption and decryption.
  final pulumi.Input<String?>? additionalAuthenticatedData,

  /// The ciphertext to be decrypted, encoded in base64
  required final pulumi.Input<String> ciphertext,

  /// The id of the CryptoKey that will be used to
  /// decrypt the provided ciphertext. This is represented by the format
  /// `{projectId}/{location}/{keyRingName}/{cryptoKeyName}`.
  required final pulumi.Input<String> cryptoKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalAuthenticatedData': ?additionalAuthenticatedData,
      'ciphertext': ciphertext,
      'cryptoKey': cryptoKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalAuthenticatedData: pulumi.decodeOptionalInput(
        map['additionalAuthenticatedData'],
        pulumi.decodeString,
      ),
      ciphertext: pulumi.decodeInput(map['ciphertext'], pulumi.decodeString),
      cryptoKey: pulumi.decodeInput(map['cryptoKey'], pulumi.decodeString),
    );
  }
}
