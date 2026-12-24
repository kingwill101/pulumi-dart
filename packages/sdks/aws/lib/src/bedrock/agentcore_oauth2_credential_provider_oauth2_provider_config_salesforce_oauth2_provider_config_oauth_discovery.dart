// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_oauth2_credential_provider_oauth2_provider_config_salesforce_oauth2_provider_config_oauth_discovery_authorization_server_metadata.dart';

class const AgentcoreOauth2CredentialProviderOauth2ProviderConfigSalesforceOauth2ProviderConfigOauthDiscovery({
  /// OAuth2 authorization server metadata resolved by the service. See `authorizationServerMetadata` Block above.
  required final pulumi.Input<
    List<
      AgentcoreOauth2CredentialProviderOauth2ProviderConfigSalesforceOauth2ProviderConfigOauthDiscoveryAuthorizationServerMetadata
    >
  >
  authorizationServerMetadatas,

  /// OpenID Connect discovery URL resolved by the service.
  required final pulumi.Input<String> discoveryUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationServerMetadatas':
          pulumi.Input.mapInputValue<
            List<
              AgentcoreOauth2CredentialProviderOauth2ProviderConfigSalesforceOauth2ProviderConfigOauthDiscoveryAuthorizationServerMetadata
            >,
            List<Map<String, dynamic>>
          >(
            authorizationServerMetadatas,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreOauth2CredentialProviderOauth2ProviderConfigSalesforceOauth2ProviderConfigOauthDiscoveryAuthorizationServerMetadata,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'discoveryUrl': discoveryUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationServerMetadatas: pulumi.decodeInput(
        map['authorizationServerMetadatas'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreOauth2CredentialProviderOauth2ProviderConfigSalesforceOauth2ProviderConfigOauthDiscoveryAuthorizationServerMetadata
              .fromMap,
        ),
      ),
      discoveryUrl: pulumi.decodeInput(
        map['discoveryUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
