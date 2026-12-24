// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudkms_v1_get_crypto_key_version_args_doc}
/// Arguments for getCryptoKeyVersion.
/// {@endtemplate}
/// {@macro pulumi_cloudkms_v1_get_crypto_key_version_args_doc}
class const GetCryptoKeyVersionArgs({
  required final pulumi.Input<String> cryptoKeyId,
  required final pulumi.Input<String> cryptoKeyVersionId,
  required final pulumi.Input<String> keyRingId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cryptoKeyId': cryptoKeyId,
      'cryptoKeyVersionId': cryptoKeyVersionId,
      'keyRingId': keyRingId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cryptoKeyId: pulumi.decodeInput(map['cryptoKeyId'], pulumi.decodeString),
      cryptoKeyVersionId: pulumi.decodeInput(
        map['cryptoKeyVersionId'],
        pulumi.decodeString,
      ),
      keyRingId: pulumi.decodeInput(map['keyRingId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
