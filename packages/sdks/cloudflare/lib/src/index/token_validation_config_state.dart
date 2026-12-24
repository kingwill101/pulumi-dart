// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'token_validation_config_credentials.dart';

/// Input properties used for looking up and filtering TokenValidationConfig resources.
class const TokenValidationConfigState({
  final pulumi.Input<String?>? createdAt,

  /// Request payload for create and PUT credentials operations. Provided keys define the complete stored key set. Key identities (`{alg,kid}`) must be unique.
  final pulumi.Input<TokenValidationConfigCredentials?>? credentials,
  final pulumi.Input<String?>? description,
  final pulumi.Input<String?>? lastUpdated,
  final pulumi.Input<String?>? title,
  final pulumi.Input<List<String>?>? tokenSources,

  /// Available values: "JWT".
  final pulumi.Input<String?>? tokenType,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            TokenValidationConfigCredentials,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'description': ?description,
      'lastUpdated': ?lastUpdated,
      'title': ?title,
      'tokenSources': ?tokenSources,
      'tokenType': ?tokenType,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      credentials: pulumi.decodeOptionalObjectInput(
        map['credentials'],
        TokenValidationConfigCredentials.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      lastUpdated: pulumi.decodeOptionalInput(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
      tokenSources: pulumi.decodeOptionalInput(
        map['tokenSources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tokenType: pulumi.decodeOptionalInput(
        map['tokenType'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
