// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_crypto_key_versions_public_key.dart';
import 'get_crypto_key_versions_version.dart';

/// Result data returned by getCryptoKeyVersions.
class const GetCryptoKeyVersionsResult({
  final String? cryptoKey,
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetCryptoKeyVersionsPublicKey>? publicKeys,

  /// A list of all the retrieved crypto key versions from the provided crypto key. This list is influenced by the provided filter argument.
  final List<GetCryptoKeyVersionsVersion>? versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cryptoKey': ?cryptoKey,
      'filter': ?filter,
      'id': ?id,
      'publicKeys': ?switch (publicKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCryptoKeyVersionsPublicKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'versions': ?switch (versions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCryptoKeyVersionsVersion,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cryptoKey: pulumi.decodeOptional(map['cryptoKey'], pulumi.decodeString),
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      publicKeys: pulumi.decodeOptional(
        map['publicKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCryptoKeyVersionsPublicKey.fromMap,
        ),
      ),
      versions: pulumi.decodeOptional(
        map['versions'],
        (value) =>
            pulumi.decodeObjectList(value, GetCryptoKeyVersionsVersion.fromMap),
      ),
    );
  }
}
