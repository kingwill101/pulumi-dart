// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listTenantAccessSecrets.
class const ListTenantAccessSecretsResult({
  /// Determines whether direct access is enabled.
  final bool? enabled,

  /// Access Information type ('access' or 'gitAccess')
  final String? id,

  /// Primary access key. This property will not be filled on 'GET' operations! Use '/listSecrets' POST request to get the value.
  final String? primaryKey,

  /// Principal (User) Identifier.
  final String? principalId,

  /// Secondary access key. This property will not be filled on 'GET' operations! Use '/listSecrets' POST request to get the value.
  final String? secondaryKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'id': ?id,
      'primaryKey': ?primaryKey,
      'principalId': ?principalId,
      'secondaryKey': ?secondaryKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      primaryKey: pulumi.decodeOptional(map['primaryKey'], pulumi.decodeString),
      principalId: pulumi.decodeOptional(
        map['principalId'],
        pulumi.decodeString,
      ),
      secondaryKey: pulumi.decodeOptional(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
    );
  }
}
