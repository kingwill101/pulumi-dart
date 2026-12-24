// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_toolset_open_api_toolset_api_authentication_api_key_config.dart';
import 'app_version_snapshot_toolset_open_api_toolset_api_authentication_bearer_token_config.dart';
import 'app_version_snapshot_toolset_open_api_toolset_api_authentication_oauth_config.dart';
import 'app_version_snapshot_toolset_open_api_toolset_api_authentication_service_account_auth_config.dart';

class const AppVersionSnapshotToolsetOpenApiToolsetApiAuthentication({
  /// (Output)
  /// Configurations for authentication with API key.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotToolsetOpenApiToolsetApiAuthenticationApiKeyConfig>?
  >?
  apiKeyConfigs,

  /// (Output)
  /// Configurations for authentication with a bearer token.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      AppVersionSnapshotToolsetOpenApiToolsetApiAuthenticationBearerTokenConfig
    >?
  >?
  bearerTokenConfigs,

  /// (Output)
  /// Configurations for authentication with OAuth.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotToolsetOpenApiToolsetApiAuthenticationOauthConfig>?
  >?
  oauthConfigs,

  /// (Output)
  /// Configurations for authentication using a custom service account.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      AppVersionSnapshotToolsetOpenApiToolsetApiAuthenticationServiceAccountAuthConfig
    >?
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
            List<
              AppVersionSnapshotToolsetOpenApiToolsetApiAuthenticationApiKeyConfig
            >,
            List<Map<String, dynamic>>
          >(
            apiKeyConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolsetOpenApiToolsetApiAuthenticationApiKeyConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bearerTokenConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AppVersionSnapshotToolsetOpenApiToolsetApiAuthenticationBearerTokenConfig
            >,
            List<Map<String, dynamic>>
          >(
            bearerTokenConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolsetOpenApiToolsetApiAuthenticationBearerTokenConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'oauthConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AppVersionSnapshotToolsetOpenApiToolsetApiAuthenticationOauthConfig
            >,
            List<Map<String, dynamic>>
          >(
            oauthConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolsetOpenApiToolsetApiAuthenticationOauthConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceAccountAuthConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AppVersionSnapshotToolsetOpenApiToolsetApiAuthenticationServiceAccountAuthConfig
            >,
            List<Map<String, dynamic>>
          >(
            serviceAccountAuthConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolsetOpenApiToolsetApiAuthenticationServiceAccountAuthConfig,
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
          AppVersionSnapshotToolsetOpenApiToolsetApiAuthenticationApiKeyConfig
              .fromMap,
        ),
      ),
      bearerTokenConfigs: pulumi.decodeOptionalInput(
        map['bearerTokenConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotToolsetOpenApiToolsetApiAuthenticationBearerTokenConfig
              .fromMap,
        ),
      ),
      oauthConfigs: pulumi.decodeOptionalInput(
        map['oauthConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotToolsetOpenApiToolsetApiAuthenticationOauthConfig
              .fromMap,
        ),
      ),
      serviceAccountAuthConfigs: pulumi.decodeOptionalInput(
        map['serviceAccountAuthConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotToolsetOpenApiToolsetApiAuthenticationServiceAccountAuthConfig
              .fromMap,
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
