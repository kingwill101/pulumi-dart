// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_remote_a2a_agent_a2a_config_api_authentication_api_key_config.dart';
import 'agent_remote_a2a_agent_a2a_config_api_authentication_bearer_token_config.dart';
import 'agent_remote_a2a_agent_a2a_config_api_authentication_oauth_config.dart';
import 'agent_remote_a2a_agent_a2a_config_api_authentication_service_account_auth_config.dart';

class const AgentRemoteA2aAgentA2aConfigApiAuthentication({
  /// Configurations for authentication with API key.
  /// Structure is documented below.
  final pulumi.Input<
    AgentRemoteA2aAgentA2aConfigApiAuthenticationApiKeyConfig?
  >?
  apiKeyConfig,

  /// Configurations for authentication with a bearer token.
  /// Structure is documented below.
  final pulumi.Input<
    AgentRemoteA2aAgentA2aConfigApiAuthenticationBearerTokenConfig?
  >?
  bearerTokenConfig,

  /// Configurations for authentication with OAuth.
  /// Structure is documented below.
  final pulumi.Input<AgentRemoteA2aAgentA2aConfigApiAuthenticationOauthConfig?>?
  oauthConfig,

  /// Configurations for authentication using a custom service account.
  /// Structure is documented below.
  final pulumi.Input<
    AgentRemoteA2aAgentA2aConfigApiAuthenticationServiceAccountAuthConfig?
  >?
  serviceAccountAuthConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKeyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentRemoteA2aAgentA2aConfigApiAuthenticationApiKeyConfig,
            Map<String, dynamic>
          >(apiKeyConfig, (value) => value.toMap()),
      'bearerTokenConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentRemoteA2aAgentA2aConfigApiAuthenticationBearerTokenConfig,
            Map<String, dynamic>
          >(bearerTokenConfig, (value) => value.toMap()),
      'oauthConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentRemoteA2aAgentA2aConfigApiAuthenticationOauthConfig,
            Map<String, dynamic>
          >(oauthConfig, (value) => value.toMap()),
      'serviceAccountAuthConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentRemoteA2aAgentA2aConfigApiAuthenticationServiceAccountAuthConfig,
            Map<String, dynamic>
          >(serviceAccountAuthConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKeyConfig: pulumi.decodeOptionalObjectInput(
        map['apiKeyConfig'],
        AgentRemoteA2aAgentA2aConfigApiAuthenticationApiKeyConfig.fromMap,
      ),
      bearerTokenConfig: pulumi.decodeOptionalObjectInput(
        map['bearerTokenConfig'],
        AgentRemoteA2aAgentA2aConfigApiAuthenticationBearerTokenConfig.fromMap,
      ),
      oauthConfig: pulumi.decodeOptionalObjectInput(
        map['oauthConfig'],
        AgentRemoteA2aAgentA2aConfigApiAuthenticationOauthConfig.fromMap,
      ),
      serviceAccountAuthConfig: pulumi.decodeOptionalObjectInput(
        map['serviceAccountAuthConfig'],
        AgentRemoteA2aAgentA2aConfigApiAuthenticationServiceAccountAuthConfig
            .fromMap,
      ),
    );
  }
}
