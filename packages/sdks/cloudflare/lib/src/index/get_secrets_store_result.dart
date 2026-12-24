// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secrets_store_filter.dart';

/// Result data returned by getSecretsStore.
class const GetSecretsStoreResult({
  /// Account Identifier
  final String? accountId,

  /// When the secret was created.
  final String? created,
  final GetSecretsStoreFilter? filter,

  /// Store Identifier
  final String? id,

  /// When the secret was modified.
  final String? modified,

  /// The name of the store.
  final String? name,

  /// Store Identifier
  final String? storeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'created': ?created,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'modified': ?modified,
      'name': ?name,
      'storeId': ?storeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetSecretsStoreFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modified: pulumi.decodeOptional(map['modified'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      storeId: pulumi.decodeOptional(map['storeId'], pulumi.decodeString),
    );
  }
}
