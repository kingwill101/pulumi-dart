// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_data_response.dart';

/// Result data returned by getWorkloadIdentityPoolKey.
class const GetWorkloadIdentityPoolKeyResult({
  /// Time after which the key will be permanently purged and cannot be recovered. Note that the key may get purged before this timestamp if the total limit of keys per provider is crossed.
  final String? expireTime,

  /// Immutable. Public half of the asymmetric key.
  final KeyDataResponse? keyData,

  /// The resource name of the key.
  final String? name,

  /// The state of the key.
  final String? state,

  /// The purpose of the key.
  final String? use,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expireTime': ?expireTime,
      'keyData': ?keyData?.toMap(),
      'name': ?name,
      'state': ?state,
      'use': ?use,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      keyData: pulumi.decodeNullableObject(
        map['keyData'],
        KeyDataResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      use: pulumi.decodeOptional(map['use'], pulumi.decodeString),
    );
  }
}
