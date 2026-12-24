// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_kmscrypto_key_version_public_key.dart';

/// Result data returned by getKMSCryptoKeyVersion.
class const GetKMSCryptoKeyVersionResult({
  /// The CryptoKeyVersionAlgorithm that this CryptoKeyVersion supports.
  final String? algorithm,
  final String? cryptoKey,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The resource name for this CryptoKeyVersion in the format `projects/*/locations/*/keyRings/*/cryptoKeys/*/cryptoKeyVersions/*`
  final String? name,

  /// The ProtectionLevel describing how crypto operations are performed with this CryptoKeyVersion. See the [protectionLevel reference](https://cloud.google.com/kms/docs/reference/rest/v1/ProtectionLevel) for possible outputs.
  final String? protectionLevel,

  /// If the enclosing CryptoKey has purpose `ASYMMETRIC_SIGN` or `ASYMMETRIC_DECRYPT`, this block contains details about the public key associated to this CryptoKeyVersion. Structure is documented below.
  final List<GetKMSCryptoKeyVersionPublicKey>? publicKeys,

  /// The current state of the CryptoKeyVersion. See the [state reference](https://cloud.google.com/kms/docs/reference/rest/v1/projects.locations.keyRings.cryptoKeys.cryptoKeyVersions#CryptoKeyVersion.CryptoKeyVersionState) for possible outputs.
  final String? state,
  final int? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': ?algorithm,
      'cryptoKey': ?cryptoKey,
      'id': ?id,
      'name': ?name,
      'protectionLevel': ?protectionLevel,
      'publicKeys': ?switch (publicKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKMSCryptoKeyVersionPublicKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'state': ?state,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeOptional(map['algorithm'], pulumi.decodeString),
      cryptoKey: pulumi.decodeOptional(map['cryptoKey'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      protectionLevel: pulumi.decodeOptional(
        map['protectionLevel'],
        pulumi.decodeString,
      ),
      publicKeys: pulumi.decodeOptional(
        map['publicKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKMSCryptoKeyVersionPublicKey.fromMap,
        ),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeInt),
    );
  }
}
