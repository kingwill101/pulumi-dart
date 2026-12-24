// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayTargetCredentialProviderConfigurationOauth({
  /// Map of custom parameters to include in OAuth requests.
  final pulumi.Input<Map<String, String>?>? customParameters,

  /// URL where the end user's browser is redirected after obtaining the authorization code. Required when `grantType` is `AUTHORIZATION_CODE`.
  final pulumi.Input<String?>? defaultReturnUrl,

  /// OAuth grant type. Valid values: `CLIENT_CREDENTIALS` (machine-to-machine authentication), `AUTHORIZATION_CODE` (user-delegated access), `TOKEN_EXCHANGE` (on-behalf-of token exchange).
  final pulumi.Input<String?>? grantType,

  /// ARN of the OAuth credential provider.
  required final pulumi.Input<String> providerArn,

  /// Set of OAuth scopes to request.
  required final pulumi.Input<List<String>> scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customParameters': ?customParameters,
      'defaultReturnUrl': ?defaultReturnUrl,
      'grantType': ?grantType,
      'providerArn': providerArn,
      'scopes': scopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customParameters: pulumi.decodeOptionalInput(
        map['customParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      defaultReturnUrl: pulumi.decodeOptionalInput(
        map['defaultReturnUrl'],
        pulumi.decodeString,
      ),
      grantType: pulumi.decodeOptionalInput(
        map['grantType'],
        pulumi.decodeString,
      ),
      providerArn: pulumi.decodeInput(map['providerArn'], pulumi.decodeString),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
