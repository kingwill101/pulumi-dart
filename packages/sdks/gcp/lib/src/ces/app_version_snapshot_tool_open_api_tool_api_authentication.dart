// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_tool_open_api_tool_api_authentication_api_key_config.dart';
import 'app_version_snapshot_tool_open_api_tool_api_authentication_oauth_config.dart';
import 'app_version_snapshot_tool_open_api_tool_api_authentication_service_account_auth_config.dart';

class const AppVersionSnapshotToolOpenApiToolApiAuthentication({
  /// (Output)
  /// Configurations for authentication with API key.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotToolOpenApiToolApiAuthenticationApiKeyConfig>?
  >?
  apiKeyConfigs,

  /// (Output)
  /// Configurations for authentication with OAuth.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotToolOpenApiToolApiAuthenticationOauthConfig>?
  >?
  oauthConfigs,

  /// (Output)
  /// Configurations for authentication using a custom service account.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      AppVersionSnapshotToolOpenApiToolApiAuthenticationServiceAccountAuthConfig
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
              AppVersionSnapshotToolOpenApiToolApiAuthenticationApiKeyConfig
            >,
            List<Map<String, dynamic>>
          >(
            apiKeyConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolOpenApiToolApiAuthenticationApiKeyConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'oauthConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotToolOpenApiToolApiAuthenticationOauthConfig>,
            List<Map<String, dynamic>>
          >(
            oauthConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolOpenApiToolApiAuthenticationOauthConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceAccountAuthConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AppVersionSnapshotToolOpenApiToolApiAuthenticationServiceAccountAuthConfig
            >,
            List<Map<String, dynamic>>
          >(
            serviceAccountAuthConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolOpenApiToolApiAuthenticationServiceAccountAuthConfig,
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
          AppVersionSnapshotToolOpenApiToolApiAuthenticationApiKeyConfig
              .fromMap,
        ),
      ),
      oauthConfigs: pulumi.decodeOptionalInput(
        map['oauthConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotToolOpenApiToolApiAuthenticationOauthConfig.fromMap,
        ),
      ),
      serviceAccountAuthConfigs: pulumi.decodeOptionalInput(
        map['serviceAccountAuthConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotToolOpenApiToolApiAuthenticationServiceAccountAuthConfig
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
