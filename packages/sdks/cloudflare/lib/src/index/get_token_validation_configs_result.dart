// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_token_validation_configs_result_credentials.dart';

class const GetTokenValidationConfigsResult({
  required final pulumi.Input<String> createdAt,
  required final pulumi.Input<GetTokenValidationConfigsResultCredentials>
  credentials,
  required final pulumi.Input<String> description,

  /// UUID.
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> lastUpdated,
  required final pulumi.Input<String> title,
  required final pulumi.Input<List<String>> tokenSources,

  /// Available values: "JWT".
  required final pulumi.Input<String> tokenType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'credentials':
          pulumi.Input.mapInputValue<
            GetTokenValidationConfigsResultCredentials,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'description': description,
      'id': id,
      'lastUpdated': lastUpdated,
      'title': title,
      'tokenSources': tokenSources,
      'tokenType': tokenType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      credentials: pulumi.decodeObjectInput(
        map['credentials'],
        GetTokenValidationConfigsResultCredentials.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lastUpdated: pulumi.decodeInput(map['lastUpdated'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
      tokenSources: pulumi.decodeInput(
        map['tokenSources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tokenType: pulumi.decodeInput(map['tokenType'], pulumi.decodeString),
    );
  }
}
