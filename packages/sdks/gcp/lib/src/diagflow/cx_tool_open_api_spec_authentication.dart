// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_tool_open_api_spec_authentication_api_key_config.dart';
import 'cx_tool_open_api_spec_authentication_bearer_token_config.dart';
import 'cx_tool_open_api_spec_authentication_oauth_config.dart';
import 'cx_tool_open_api_spec_authentication_service_agent_auth_config.dart';

class const CxToolOpenApiSpecAuthentication({
  /// Config for API key auth.
  /// This field is part of a union field `authConfig`: Only one of `apiKeyConfig`, `oauthConfig`, `serviceAgentAuthConfig`, or `bearerTokenConfig` may be set.
  /// Structure is documented below.
  final pulumi.Input<CxToolOpenApiSpecAuthenticationApiKeyConfig?>?
  apiKeyConfig,

  /// Config for bearer token auth.
  /// This field is part of a union field `authConfig`: Only one of `apiKeyConfig`, `oauthConfig`, `serviceAgentAuthConfig`, or `bearerTokenConfig` may be set.
  /// Structure is documented below.
  final pulumi.Input<CxToolOpenApiSpecAuthenticationBearerTokenConfig?>?
  bearerTokenConfig,

  /// Config for OAuth.
  /// This field is part of a union field `authConfig`: Only one of `apiKeyConfig`, `oauthConfig`, `serviceAgentAuthConfig`, or `bearerTokenConfig` may be set.
  /// Structure is documented below.
  final pulumi.Input<CxToolOpenApiSpecAuthenticationOauthConfig?>? oauthConfig,

  /// Config for [Diglogflow service agent](https://cloud.google.com/iam/docs/service-agents#dialogflow-service-agent) auth.
  /// This field is part of a union field `authConfig`: Only one of `apiKeyConfig`, `oauthConfig`, `serviceAgentAuthConfig`, or `bearerTokenConfig` may be set.
  /// Structure is documented below.
  final pulumi.Input<CxToolOpenApiSpecAuthenticationServiceAgentAuthConfig?>?
  serviceAgentAuthConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKeyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CxToolOpenApiSpecAuthenticationApiKeyConfig,
            Map<String, dynamic>
          >(apiKeyConfig, (value) => value.toMap()),
      'bearerTokenConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CxToolOpenApiSpecAuthenticationBearerTokenConfig,
            Map<String, dynamic>
          >(bearerTokenConfig, (value) => value.toMap()),
      'oauthConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CxToolOpenApiSpecAuthenticationOauthConfig,
            Map<String, dynamic>
          >(oauthConfig, (value) => value.toMap()),
      'serviceAgentAuthConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CxToolOpenApiSpecAuthenticationServiceAgentAuthConfig,
            Map<String, dynamic>
          >(serviceAgentAuthConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKeyConfig: pulumi.decodeOptionalObjectInput(
        map['apiKeyConfig'],
        CxToolOpenApiSpecAuthenticationApiKeyConfig.fromMap,
      ),
      bearerTokenConfig: pulumi.decodeOptionalObjectInput(
        map['bearerTokenConfig'],
        CxToolOpenApiSpecAuthenticationBearerTokenConfig.fromMap,
      ),
      oauthConfig: pulumi.decodeOptionalObjectInput(
        map['oauthConfig'],
        CxToolOpenApiSpecAuthenticationOauthConfig.fromMap,
      ),
      serviceAgentAuthConfig: pulumi.decodeOptionalObjectInput(
        map['serviceAgentAuthConfig'],
        CxToolOpenApiSpecAuthenticationServiceAgentAuthConfig.fromMap,
      ),
    );
  }
}
