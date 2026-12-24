// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kms_get_kmssecret_asymmetric_get_kmssecret_asymmetric_args_doc}
/// Arguments for getKMSSecretAsymmetric.
/// {@endtemplate}
/// {@macro pulumi_kms_get_kmssecret_asymmetric_get_kmssecret_asymmetric_args_doc}
class const GetKMSSecretAsymmetricArgs({
  /// The ciphertext to be decrypted, encoded in base64
  required final pulumi.Input<String> ciphertext,

  /// The crc32 checksum of the `ciphertext` in hexadecimal notation. If not specified, it will be computed.
  final pulumi.Input<String?>? crc32,

  /// The id of the CryptoKey version that will be used to
  /// decrypt the provided ciphertext. This is represented by the format
  /// `projects/{project}/locations/{location}/keyRings/{keyring}/cryptoKeys/{key}/cryptoKeyVersions/{version}`.
  required final pulumi.Input<String> cryptoKeyVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ciphertext': ciphertext,
      'crc32': ?crc32,
      'cryptoKeyVersion': cryptoKeyVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ciphertext: pulumi.decodeInput(map['ciphertext'], pulumi.decodeString),
      crc32: pulumi.decodeOptionalInput(map['crc32'], pulumi.decodeString),
      cryptoKeyVersion: pulumi.decodeInput(
        map['cryptoKeyVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
