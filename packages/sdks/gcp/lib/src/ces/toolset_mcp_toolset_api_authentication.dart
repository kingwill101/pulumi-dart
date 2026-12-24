// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'toolset_mcp_toolset_api_authentication_api_key_config.dart';
import 'toolset_mcp_toolset_api_authentication_bearer_token_config.dart';
import 'toolset_mcp_toolset_api_authentication_oauth_config.dart';
import 'toolset_mcp_toolset_api_authentication_service_account_auth_config.dart';

class const ToolsetMcpToolsetApiAuthentication({
  /// Configurations for authentication with API key.
  /// Structure is documented below.
  final pulumi.Input<ToolsetMcpToolsetApiAuthenticationApiKeyConfig?>?
  apiKeyConfig,

  /// Configurations for authentication with a bearer token.
  /// Structure is documented below.
  final pulumi.Input<ToolsetMcpToolsetApiAuthenticationBearerTokenConfig?>?
  bearerTokenConfig,

  /// Configurations for authentication with OAuth.
  /// Structure is documented below.
  final pulumi.Input<ToolsetMcpToolsetApiAuthenticationOauthConfig?>?
  oauthConfig,

  /// Configurations for authentication using a custom service account.
  /// Structure is documented below.
  final pulumi.Input<
    ToolsetMcpToolsetApiAuthenticationServiceAccountAuthConfig?
  >?
  serviceAccountAuthConfig,

  /// Configurations for authentication with [ID
  /// token](https://cloud.google.com/docs/authentication/token-types#id) generated
  /// from service agent.
  final pulumi.Input<Map<String, dynamic>?>? serviceAgentIdTokenAuthConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKeyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolsetMcpToolsetApiAuthenticationApiKeyConfig,
            Map<String, dynamic>
          >(apiKeyConfig, (value) => value.toMap()),
      'bearerTokenConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolsetMcpToolsetApiAuthenticationBearerTokenConfig,
            Map<String, dynamic>
          >(bearerTokenConfig, (value) => value.toMap()),
      'oauthConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolsetMcpToolsetApiAuthenticationOauthConfig,
            Map<String, dynamic>
          >(oauthConfig, (value) => value.toMap()),
      'serviceAccountAuthConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolsetMcpToolsetApiAuthenticationServiceAccountAuthConfig,
            Map<String, dynamic>
          >(serviceAccountAuthConfig, (value) => value.toMap()),
      'serviceAgentIdTokenAuthConfig': ?serviceAgentIdTokenAuthConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKeyConfig: pulumi.decodeOptionalObjectInput(
        map['apiKeyConfig'],
        ToolsetMcpToolsetApiAuthenticationApiKeyConfig.fromMap,
      ),
      bearerTokenConfig: pulumi.decodeOptionalObjectInput(
        map['bearerTokenConfig'],
        ToolsetMcpToolsetApiAuthenticationBearerTokenConfig.fromMap,
      ),
      oauthConfig: pulumi.decodeOptionalObjectInput(
        map['oauthConfig'],
        ToolsetMcpToolsetApiAuthenticationOauthConfig.fromMap,
      ),
      serviceAccountAuthConfig: pulumi.decodeOptionalObjectInput(
        map['serviceAccountAuthConfig'],
        ToolsetMcpToolsetApiAuthenticationServiceAccountAuthConfig.fromMap,
      ),
      serviceAgentIdTokenAuthConfig: pulumi.decodeOptionalInput(
        map['serviceAgentIdTokenAuthConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
