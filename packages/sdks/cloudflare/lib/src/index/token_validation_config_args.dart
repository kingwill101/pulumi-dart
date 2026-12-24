// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'token_validation_config_credentials.dart';

/// {@template pulumi_index_token_validation_config_token_validation_config_args_doc}
/// The set of arguments for TokenValidationConfig.
/// {@endtemplate}
/// {@macro pulumi_index_token_validation_config_token_validation_config_args_doc}
class const TokenValidationConfigArgs({
  /// Request payload for create and PUT credentials operations. Provided keys define the complete stored key set. Key identities (`{alg,kid}`) must be unique.
  required final pulumi.Input<TokenValidationConfigCredentials> credentials,
  required final pulumi.Input<String> description,
  required final pulumi.Input<String> title,
  required final pulumi.Input<List<String>> tokenSources,

  /// Available values: "JWT".
  required final pulumi.Input<String> tokenType,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentials':
          pulumi.Input.mapInputValue<
            TokenValidationConfigCredentials,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'description': description,
      'title': title,
      'tokenSources': tokenSources,
      'tokenType': tokenType,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentials: pulumi.decodeObjectInput(
        map['credentials'],
        TokenValidationConfigCredentials.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
      tokenSources: pulumi.decodeInput(
        map['tokenSources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tokenType: pulumi.decodeInput(map['tokenType'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
