// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_apple_sign_in_config_response.dart';

/// Result data returned by getDefaultSupportedIdpConfig.
class const GetDefaultSupportedIdpConfigResult({
  /// Additional config for Apple-based projects.
  final GoogleCloudIdentitytoolkitAdminV2AppleSignInConfigResponse?
  appleSignInConfig,

  /// OAuth client ID.
  final String? clientId,

  /// OAuth client secret.
  final String? clientSecret,

  /// True if allows the user to sign in with the provider.
  final bool? enabled,

  /// The name of the DefaultSupportedIdpConfig resource, for example: "projects/my-awesome-project/defaultSupportedIdpConfigs/google.com"
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appleSignInConfig': ?appleSignInConfig?.toMap(),
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'enabled': ?enabled,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appleSignInConfig: pulumi.decodeNullableObject(
        map['appleSignInConfig'],
        GoogleCloudIdentitytoolkitAdminV2AppleSignInConfigResponse.fromMap,
      ),
      clientId: pulumi.decodeOptional(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeOptional(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
