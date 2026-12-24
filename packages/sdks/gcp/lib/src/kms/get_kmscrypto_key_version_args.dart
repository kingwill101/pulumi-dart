// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kms_get_kmscrypto_key_version_get_kmscrypto_key_version_args_doc}
/// Arguments for getKMSCryptoKeyVersion.
/// {@endtemplate}
/// {@macro pulumi_kms_get_kmscrypto_key_version_get_kmscrypto_key_version_args_doc}
class const GetKMSCryptoKeyVersionArgs({
  /// The `id` of the Google Cloud Platform CryptoKey to which the key version belongs. This is also the `id` field of the
  /// `gcp.kms.CryptoKey` resource/datasource.
  required final pulumi.Input<String> cryptoKey,

  /// The version number for this CryptoKeyVersion. Defaults to `1`.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cryptoKey': cryptoKey, 'version': ?version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cryptoKey: pulumi.decodeInput(map['cryptoKey'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
