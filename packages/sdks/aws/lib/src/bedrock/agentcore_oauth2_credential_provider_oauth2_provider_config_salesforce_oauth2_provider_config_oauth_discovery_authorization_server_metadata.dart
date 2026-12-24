// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreOauth2CredentialProviderOauth2ProviderConfigSalesforceOauth2ProviderConfigOauthDiscoveryAuthorizationServerMetadata({
  /// OAuth2 authorization endpoint URL.
  required final pulumi.Input<String> authorizationEndpoint,

  /// OAuth2 authorization server issuer identifier.
  required final pulumi.Input<String> issuer,

  /// Set of OAuth2 response types supported by the authorization server.
  required final pulumi.Input<List<String>> responseTypes,

  /// OAuth2 token endpoint URL.
  required final pulumi.Input<String> tokenEndpoint,

  /// List of authentication methods supported by the token endpoint.
  required final pulumi.Input<List<String>> tokenEndpointAuthMethods,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationEndpoint': authorizationEndpoint,
      'issuer': issuer,
      'responseTypes': responseTypes,
      'tokenEndpoint': tokenEndpoint,
      'tokenEndpointAuthMethods': tokenEndpointAuthMethods,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationEndpoint: pulumi.decodeInput(
        map['authorizationEndpoint'],
        pulumi.decodeString,
      ),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      responseTypes: pulumi.decodeInput(
        map['responseTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tokenEndpoint: pulumi.decodeInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
      tokenEndpointAuthMethods: pulumi.decodeInput(
        map['tokenEndpointAuthMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
