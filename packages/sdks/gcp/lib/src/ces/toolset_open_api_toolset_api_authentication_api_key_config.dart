// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ToolsetOpenApiToolsetApiAuthenticationApiKeyConfig({
  /// The name of the SecretManager secret version resource storing the API key.
  /// Format: `projects/{project}/secrets/{secret}/versions/{version}`
  /// Note: You should grant `roles/secretmanager.secretAccessor` role to the CES
  /// service agent
  /// `service-@gcp-sa-ces.iam.gserviceaccount.com`.
  required final pulumi.Input<String> apiKeySecretVersion,

  /// The parameter name or the header name of the API key.
  /// E.g., If the API request is "https://example.com/act?X-Api-Key=", "X-Api-Key" would be the parameter name.
  required final pulumi.Input<String> keyName,

  /// Key location in the request. For API key auth on MCP toolsets,
  /// the API key can only be sent in the request header.
  /// Possible values:
  /// HEADER
  required final pulumi.Input<String> requestLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKeySecretVersion': apiKeySecretVersion,
      'keyName': keyName,
      'requestLocation': requestLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKeySecretVersion: pulumi.decodeInput(
        map['apiKeySecretVersion'],
        pulumi.decodeString,
      ),
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      requestLocation: pulumi.decodeInput(
        map['requestLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
