// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_key_pair_filter.dart';

/// Result data returned by getKeyPair.
class const GetKeyPairResult({
  /// ARN of the Key Pair.
  final String? arn,

  /// Timestamp for when the key pair was created in ISO 8601 format.
  final String? createTime,
  final List<GetKeyPairFilter>? filters,

  /// SHA-1 digest of the DER encoded private key.
  final String? fingerprint,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? includePublicKey,
  final String? keyName,
  final String? keyPairId,

  /// Type of key pair.
  final String? keyType,

  /// Public key material.
  final String? publicKey,
  final String? region,

  /// Any tags assigned to the Key Pair.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createTime': ?createTime,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetKeyPairFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'fingerprint': ?fingerprint,
      'id': ?id,
      'includePublicKey': ?includePublicKey,
      'keyName': ?keyName,
      'keyPairId': ?keyPairId,
      'keyType': ?keyType,
      'publicKey': ?publicKey,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetKeyPairFilter.fromMap),
      ),
      fingerprint: pulumi.decodeOptional(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includePublicKey: pulumi.decodeOptional(
        map['includePublicKey'],
        pulumi.decodeBool,
      ),
      keyName: pulumi.decodeOptional(map['keyName'], pulumi.decodeString),
      keyPairId: pulumi.decodeOptional(map['keyPairId'], pulumi.decodeString),
      keyType: pulumi.decodeOptional(map['keyType'], pulumi.decodeString),
      publicKey: pulumi.decodeOptional(map['publicKey'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
