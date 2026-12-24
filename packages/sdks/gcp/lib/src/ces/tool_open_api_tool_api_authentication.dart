// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_open_api_tool_api_authentication_api_key_config.dart';
import 'tool_open_api_tool_api_authentication_bearer_token_config.dart';
import 'tool_open_api_tool_api_authentication_oauth_config.dart';
import 'tool_open_api_tool_api_authentication_service_account_auth_config.dart';

class const ToolOpenApiToolApiAuthentication({
  /// (Output)
  /// Configurations for authentication with API key.
  /// Structure is documented below.
  final pulumi.Input<List<ToolOpenApiToolApiAuthenticationApiKeyConfig>?>?
  apiKeyConfigs,

  /// (Output)
  /// Configurations for authentication with a bearer token.
  /// Structure is documented below.
  final pulumi.Input<List<ToolOpenApiToolApiAuthenticationBearerTokenConfig>?>?
  bearerTokenConfigs,

  /// (Output)
  /// Configurations for authentication with OAuth.
  /// Structure is documented below.
  final pulumi.Input<List<ToolOpenApiToolApiAuthenticationOauthConfig>?>?
  oauthConfigs,

  /// (Output)
  /// Configurations for authentication using a custom service account.
  /// Structure is documented below.
  final pulumi.Input<
    List<ToolOpenApiToolApiAuthenticationServiceAccountAuthConfig>?
  >?
  serviceAccountAuthConfigs,

  /// (Output)
  /// Configurations for authentication with [ID
  /// token](https://cloud.google.com/docs/authentication/token-types#id) generated
  /// from service agent.
  final pulumi.Input<List<Map<String, dynamic>>?>?
  serviceAgentIdTokenAuthConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKeyConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ToolOpenApiToolApiAuthenticationApiKeyConfig>,
            List<Map<String, dynamic>>
          >(
            apiKeyConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ToolOpenApiToolApiAuthenticationApiKeyConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bearerTokenConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ToolOpenApiToolApiAuthenticationBearerTokenConfig>,
            List<Map<String, dynamic>>
          >(
            bearerTokenConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ToolOpenApiToolApiAuthenticationBearerTokenConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'oauthConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ToolOpenApiToolApiAuthenticationOauthConfig>,
            List<Map<String, dynamic>>
          >(
            oauthConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ToolOpenApiToolApiAuthenticationOauthConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceAccountAuthConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ToolOpenApiToolApiAuthenticationServiceAccountAuthConfig>,
            List<Map<String, dynamic>>
          >(
            serviceAccountAuthConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ToolOpenApiToolApiAuthenticationServiceAccountAuthConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceAgentIdTokenAuthConfigs': ?serviceAgentIdTokenAuthConfigs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKeyConfigs: pulumi.decodeOptionalInput(
        map['apiKeyConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ToolOpenApiToolApiAuthenticationApiKeyConfig.fromMap,
        ),
      ),
      bearerTokenConfigs: pulumi.decodeOptionalInput(
        map['bearerTokenConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ToolOpenApiToolApiAuthenticationBearerTokenConfig.fromMap,
        ),
      ),
      oauthConfigs: pulumi.decodeOptionalInput(
        map['oauthConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ToolOpenApiToolApiAuthenticationOauthConfig.fromMap,
        ),
      ),
      serviceAccountAuthConfigs: pulumi.decodeOptionalInput(
        map['serviceAccountAuthConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ToolOpenApiToolApiAuthenticationServiceAccountAuthConfig.fromMap,
        ),
      ),
      serviceAgentIdTokenAuthConfigs: pulumi.decodeOptionalInput(
        map['serviceAgentIdTokenAuthConfigs'],
        (value) => pulumi.decodeList(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
    );
  }
}
