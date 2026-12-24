// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_crypto_key_versions_version_public_key.dart';

class const GetCryptoKeyVersionsVersion({
  /// The CryptoKeyVersionAlgorithm that this CryptoKeyVersion supports.
  required final pulumi.Input<String> algorithm,

  /// The `id` of the Google Cloud Platform CryptoKey to which the key version belongs. This is also the `id` field of the
  /// `gcp.kms.CryptoKey` resource/datasource.
  required final pulumi.Input<String> cryptoKey,
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> protectionLevel,
  required final pulumi.Input<List<GetCryptoKeyVersionsVersionPublicKey>>
  publicKeys,
  required final pulumi.Input<String> state,
  required final pulumi.Input<int> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': algorithm,
      'cryptoKey': cryptoKey,
      'id': id,
      'name': name,
      'protectionLevel': protectionLevel,
      'publicKeys':
          pulumi.Input.mapInputValue<
            List<GetCryptoKeyVersionsVersionPublicKey>,
            List<Map<String, dynamic>>
          >(
            publicKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetCryptoKeyVersionsVersionPublicKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': state,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeInput(map['algorithm'], pulumi.decodeString),
      cryptoKey: pulumi.decodeInput(map['cryptoKey'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protectionLevel: pulumi.decodeInput(
        map['protectionLevel'],
        pulumi.decodeString,
      ),
      publicKeys: pulumi.decodeInput(
        map['publicKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCryptoKeyVersionsVersionPublicKey.fromMap,
        ),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeInt),
    );
  }
}
