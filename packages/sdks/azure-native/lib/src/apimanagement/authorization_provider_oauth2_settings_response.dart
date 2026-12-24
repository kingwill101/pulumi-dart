// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_provider_oauth2_grant_types_response.dart';

/// OAuth2 settings details
class const AuthorizationProviderOAuth2SettingsResponse({
  /// OAuth2 settings
  final pulumi.Input<AuthorizationProviderOAuth2GrantTypesResponse?>?
  grantTypes,

  /// Redirect URL to be set in the OAuth application.
  final pulumi.Input<String?>? redirectUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grantTypes':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorizationProviderOAuth2GrantTypesResponse,
            Map<String, dynamic>
          >(grantTypes, (value) => value.toMap()),
      'redirectUrl': ?redirectUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grantTypes: pulumi.decodeOptionalObjectInput(
        map['grantTypes'],
        AuthorizationProviderOAuth2GrantTypesResponse.fromMap,
      ),
      redirectUrl: pulumi.decodeOptionalInput(
        map['redirectUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
