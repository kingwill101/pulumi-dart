// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_crypto_keys_key.dart';

/// Result data returned by getCryptoKeys.
class const GetCryptoKeysResult({
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? keyRing,

  /// A list of all the retrieved keys from the provided key ring. This list is influenced by the provided filter argument.
  final List<GetCryptoKeysKey>? keys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'id': ?id,
      'keyRing': ?keyRing,
      'keys': ?switch (keys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetCryptoKeysKey, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyRing: pulumi.decodeOptional(map['keyRing'], pulumi.decodeString),
      keys: pulumi.decodeOptional(
        map['keys'],
        (value) => pulumi.decodeObjectList(value, GetCryptoKeysKey.fromMap),
      ),
    );
  }
}
