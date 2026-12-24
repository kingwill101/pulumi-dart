// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_key_response.dart';

/// Result data returned by listWorkspaceKeys.
class const ListWorkspaceKeysResult({
  /// Indicator of enablement of the Quantum workspace Api keys.
  final bool? apiKeyEnabled,

  /// The connection string of the primary api key.
  final String? primaryConnectionString,

  /// The quantum workspace primary api key.
  final ApiKeyResponse? primaryKey,

  /// The connection string of the secondary api key.
  final String? secondaryConnectionString,

  /// The quantum workspace secondary api key.
  final ApiKeyResponse? secondaryKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKeyEnabled': ?apiKeyEnabled,
      'primaryConnectionString': ?primaryConnectionString,
      'primaryKey': ?primaryKey?.toMap(),
      'secondaryConnectionString': ?secondaryConnectionString,
      'secondaryKey': ?secondaryKey?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKeyEnabled: pulumi.decodeOptional(
        map['apiKeyEnabled'],
        pulumi.decodeBool,
      ),
      primaryConnectionString: pulumi.decodeOptional(
        map['primaryConnectionString'],
        pulumi.decodeString,
      ),
      primaryKey: pulumi.decodeNullableObject(
        map['primaryKey'],
        ApiKeyResponse.fromMap,
      ),
      secondaryConnectionString: pulumi.decodeOptional(
        map['secondaryConnectionString'],
        pulumi.decodeString,
      ),
      secondaryKey: pulumi.decodeNullableObject(
        map['secondaryKey'],
        ApiKeyResponse.fromMap,
      ),
    );
  }
}
