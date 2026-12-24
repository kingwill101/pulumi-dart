// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secrets_store_secret_filter.dart';

/// Result data returned by getSecretsStoreSecret.
class const GetSecretsStoreSecretResult({
  /// Account Identifier
  final String? accountId,

  /// Freeform text describing the secret.
  final String? comment,

  /// When the secret was created.
  final String? created,
  final GetSecretsStoreSecretFilter? filter,

  /// Secret identifier tag.
  final String? id,

  /// When the secret was modified.
  final String? modified,

  /// The name of the secret.
  final String? name,

  /// The list of services that can use this secret, or null when the secret inherits its store's scopes. Set it to null in a patch to inherit again. An empty list lets no service use the secret.
  final List<String>? scopes,

  /// Secret identifier tag.
  final String? secretId,

  /// Available values: "pending", "active", "deleted".
  final String? status,

  /// Store Identifier
  final String? storeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'comment': ?comment,
      'created': ?created,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'modified': ?modified,
      'name': ?name,
      'scopes': ?scopes,
      'secretId': ?secretId,
      'status': ?status,
      'storeId': ?storeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      comment: pulumi.decodeOptional(map['comment'], pulumi.decodeString),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetSecretsStoreSecretFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modified: pulumi.decodeOptional(map['modified'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      scopes: pulumi.decodeOptional(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      secretId: pulumi.decodeOptional(map['secretId'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      storeId: pulumi.decodeOptional(map['storeId'], pulumi.decodeString),
    );
  }
}
