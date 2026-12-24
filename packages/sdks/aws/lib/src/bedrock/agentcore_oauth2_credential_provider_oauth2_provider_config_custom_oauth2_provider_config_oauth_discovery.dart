// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_oauth2_credential_provider_oauth2_provider_config_custom_oauth2_provider_config_oauth_discovery_authorization_server_metadata.dart';

class const AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigOauthDiscovery({
  /// OAuth2 authorization server metadata resolved by the service. See `authorizationServerMetadata` Block above.
  final pulumi.Input<
    AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigOauthDiscoveryAuthorizationServerMetadata?
  >?
  authorizationServerMetadata,

  /// OpenID Connect discovery URL resolved by the service.
  final pulumi.Input<String?>? discoveryUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationServerMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigOauthDiscoveryAuthorizationServerMetadata,
            Map<String, dynamic>
          >(authorizationServerMetadata, (value) => value.toMap()),
      'discoveryUrl': ?discoveryUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationServerMetadata: pulumi.decodeOptionalObjectInput(
        map['authorizationServerMetadata'],
        AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigOauthDiscoveryAuthorizationServerMetadata
            .fromMap,
      ),
      discoveryUrl: pulumi.decodeOptionalInput(
        map['discoveryUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
