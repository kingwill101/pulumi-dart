// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_token_validation_config_credentials.dart';

/// Result data returned by getTokenValidationConfig.
class const GetTokenValidationConfigResult({
  /// UUID.
  final String? configId,
  final String? createdAt,
  final GetTokenValidationConfigCredentials? credentials,
  final String? description,

  /// UUID.
  final String? id,
  final String? lastUpdated,
  final String? title,
  final List<String>? tokenSources,

  /// Available values: "JWT".
  final String? tokenType,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configId': ?configId,
      'createdAt': ?createdAt,
      'credentials': ?credentials?.toMap(),
      'description': ?description,
      'id': ?id,
      'lastUpdated': ?lastUpdated,
      'title': ?title,
      'tokenSources': ?tokenSources,
      'tokenType': ?tokenType,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configId: pulumi.decodeOptional(map['configId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      credentials: pulumi.decodeNullableObject(
        map['credentials'],
        GetTokenValidationConfigCredentials.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastUpdated: pulumi.decodeOptional(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
      tokenSources: pulumi.decodeOptional(
        map['tokenSources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tokenType: pulumi.decodeOptional(map['tokenType'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
