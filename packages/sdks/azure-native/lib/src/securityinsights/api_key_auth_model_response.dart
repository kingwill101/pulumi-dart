// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model for authentication with the API Key. Will result in additional header on the request (default behavior) to the remote server: 'ApiKeyName: ApiKeyIdentifier ApiKey'. If 'IsApiKeyInPostPayload' is true it will send it in the body of the request and not the header.
class const ApiKeyAuthModelResponse({
  /// API Key for the user secret key credential
  required final pulumi.Input<String> apiKey,

  /// API Key Identifier
  final pulumi.Input<String?>? apiKeyIdentifier,

  /// API Key name
  required final pulumi.Input<String> apiKeyName,

  /// Flag to indicate if API key is set in HTTP POST payload
  final pulumi.Input<bool?>? isApiKeyInPostPayload,

  /// Type of paging
  /// Expected value is 'APIKey'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': apiKey,
      'apiKeyIdentifier': ?apiKeyIdentifier,
      'apiKeyName': apiKeyName,
      'isApiKeyInPostPayload': ?isApiKeyInPostPayload,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeInput(map['apiKey'], pulumi.decodeString),
      apiKeyIdentifier: pulumi.decodeOptionalInput(
        map['apiKeyIdentifier'],
        pulumi.decodeString,
      ),
      apiKeyName: pulumi.decodeInput(map['apiKeyName'], pulumi.decodeString),
      isApiKeyInPostPayload: pulumi.decodeOptionalInput(
        map['isApiKeyInPostPayload'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
