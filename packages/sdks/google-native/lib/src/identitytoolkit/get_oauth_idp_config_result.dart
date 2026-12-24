// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_oauth_response_type_response.dart';

/// Result data returned by getOauthIdpConfig.
class const GetOauthIdpConfigResult({
  /// The client id of an OAuth client.
  final String? clientId,

  /// The client secret of the OAuth client, to enable OIDC code flow.
  final String? clientSecret,

  /// The config's display name set by developers.
  final String? displayName,

  /// True if allows the user to sign in with the provider.
  final bool? enabled,

  /// For OIDC Idps, the issuer identifier.
  final String? issuer,

  /// The name of the OAuthIdpConfig resource, for example: 'projects/my-awesome-project/oauthIdpConfigs/oauth-config-id'. Ignored during create requests.
  final String? name,

  /// The response type to request for in the OAuth authorization flow. You can set either `id_token` or `code` to true, but not both. Setting both types to be simultaneously true (`{code: true, id_token: true}`) is not yet supported.
  final GoogleCloudIdentitytoolkitAdminV2OAuthResponseTypeResponse?
  responseType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'displayName': ?displayName,
      'enabled': ?enabled,
      'issuer': ?issuer,
      'name': ?name,
      'responseType': ?responseType?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptional(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeOptional(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      issuer: pulumi.decodeOptional(map['issuer'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      responseType: pulumi.decodeNullableObject(
        map['responseType'],
        GoogleCloudIdentitytoolkitAdminV2OAuthResponseTypeResponse.fromMap,
      ),
    );
  }
}
