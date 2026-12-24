// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_open_api_spec_authentication_api_key_config.dart';
import 'tool_open_api_spec_authentication_bearer_token_config.dart';
import 'tool_open_api_spec_authentication_oauth_config.dart';
import 'tool_open_api_spec_authentication_service_agent_auth_config.dart';

class const ToolOpenApiSpecAuthentication({
  /// Config for API key auth.
  /// This field is part of a union field `authConfig`: Only one of `apiKeyConfig`, `oauthConfig`, `serviceAgentAuthConfig`, or `bearerTokenConfig` may be set.
  /// Structure is documented below.
  final pulumi.Input<ToolOpenApiSpecAuthenticationApiKeyConfig?>? apiKeyConfig,

  /// Config for bearer token auth.
  /// This field is part of a union field `authConfig`: Only one of `apiKeyConfig`, `oauthConfig`, `serviceAgentAuthConfig`, or `bearerTokenConfig` may be set.
  /// Structure is documented below.
  final pulumi.Input<ToolOpenApiSpecAuthenticationBearerTokenConfig?>?
  bearerTokenConfig,

  /// Config for OAuth.
  /// This field is part of a union field `authConfig`: Only one of `apiKeyConfig`, `oauthConfig`, `serviceAgentAuthConfig`, or `bearerTokenConfig` may be set.
  /// Structure is documented below.
  final pulumi.Input<ToolOpenApiSpecAuthenticationOauthConfig?>? oauthConfig,

  /// Config for [Dialogflow service agent](https://cloud.google.com/iam/docs/service-agents#dialogflow-service-agent) auth.
  /// This field is part of a union field `authConfig`: Only one of `apiKeyConfig`, `oauthConfig`, `serviceAgentAuthConfig`, or `bearerTokenConfig` may be set.
  /// Structure is documented below.
  final pulumi.Input<ToolOpenApiSpecAuthenticationServiceAgentAuthConfig?>?
  serviceAgentAuthConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKeyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolOpenApiSpecAuthenticationApiKeyConfig,
            Map<String, dynamic>
          >(apiKeyConfig, (value) => value.toMap()),
      'bearerTokenConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolOpenApiSpecAuthenticationBearerTokenConfig,
            Map<String, dynamic>
          >(bearerTokenConfig, (value) => value.toMap()),
      'oauthConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolOpenApiSpecAuthenticationOauthConfig,
            Map<String, dynamic>
          >(oauthConfig, (value) => value.toMap()),
      'serviceAgentAuthConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolOpenApiSpecAuthenticationServiceAgentAuthConfig,
            Map<String, dynamic>
          >(serviceAgentAuthConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKeyConfig: pulumi.decodeOptionalObjectInput(
        map['apiKeyConfig'],
        ToolOpenApiSpecAuthenticationApiKeyConfig.fromMap,
      ),
      bearerTokenConfig: pulumi.decodeOptionalObjectInput(
        map['bearerTokenConfig'],
        ToolOpenApiSpecAuthenticationBearerTokenConfig.fromMap,
      ),
      oauthConfig: pulumi.decodeOptionalObjectInput(
        map['oauthConfig'],
        ToolOpenApiSpecAuthenticationOauthConfig.fromMap,
      ),
      serviceAgentAuthConfig: pulumi.decodeOptionalObjectInput(
        map['serviceAgentAuthConfig'],
        ToolOpenApiSpecAuthenticationServiceAgentAuthConfig.fromMap,
      ),
    );
  }
}
