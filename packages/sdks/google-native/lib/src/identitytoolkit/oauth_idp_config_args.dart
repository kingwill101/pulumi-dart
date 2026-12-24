// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_oauth_response_type.dart';

/// {@template pulumi_identitytoolkit_v2_oauth_idp_config_args_doc}
/// The set of arguments for OauthIdpConfig.
/// {@endtemplate}
/// {@macro pulumi_identitytoolkit_v2_oauth_idp_config_args_doc}
class const OauthIdpConfigArgs({
  /// The client id of an OAuth client.
  final pulumi.Input<String?>? clientId,

  /// The client secret of the OAuth client, to enable OIDC code flow.
  final pulumi.Input<String?>? clientSecret,

  /// The config's display name set by developers.
  final pulumi.Input<String?>? displayName,

  /// True if allows the user to sign in with the provider.
  final pulumi.Input<bool?>? enabled,

  /// For OIDC Idps, the issuer identifier.
  final pulumi.Input<String?>? issuer,

  /// The name of the OAuthIdpConfig resource, for example: 'projects/my-awesome-project/oauthIdpConfigs/oauth-config-id'. Ignored during create requests.
  final pulumi.Input<String?>? name,

  /// The id to use for this config.
  final pulumi.Input<String?>? oauthIdpConfigId,
  final pulumi.Input<String?>? project,

  /// The response type to request for in the OAuth authorization flow. You can set either `id_token` or `code` to true, but not both. Setting both types to be simultaneously true (`{code: true, id_token: true}`) is not yet supported.
  final pulumi.Input<GoogleCloudIdentitytoolkitAdminV2OAuthResponseType?>?
  responseType,
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'displayName': ?displayName,
      'enabled': ?enabled,
      'issuer': ?issuer,
      'name': ?name,
      'oauthIdpConfigId': ?oauthIdpConfigId,
      'project': ?project,
      'responseType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIdentitytoolkitAdminV2OAuthResponseType,
            Map<String, dynamic>
          >(responseType, (value) => value.toMap()),
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      oauthIdpConfigId: pulumi.decodeOptionalInput(
        map['oauthIdpConfigId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      responseType: pulumi.decodeOptionalObjectInput(
        map['responseType'],
        GoogleCloudIdentitytoolkitAdminV2OAuthResponseType.fromMap,
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
