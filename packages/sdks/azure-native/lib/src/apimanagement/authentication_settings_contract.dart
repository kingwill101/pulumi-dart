// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oauth2_authentication_settings_contract.dart';
import 'open_id_authentication_settings_contract.dart';

/// API Authentication Settings.
class const AuthenticationSettingsContract({
  /// OAuth2 Authentication settings
  final pulumi.Input<OAuth2AuthenticationSettingsContract?>? oAuth2,

  /// Collection of OAuth2 authentication settings included into this API.
  final pulumi.Input<List<OAuth2AuthenticationSettingsContract>?>?
  oAuth2AuthenticationSettings,

  /// OpenID Connect Authentication Settings
  final pulumi.Input<OpenIdAuthenticationSettingsContract?>? openid,

  /// Collection of Open ID Connect authentication settings included into this API.
  final pulumi.Input<List<OpenIdAuthenticationSettingsContract>?>?
  openidAuthenticationSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oAuth2':
          ?pulumi.Input.mapOptionalInputValue<
            OAuth2AuthenticationSettingsContract,
            Map<String, dynamic>
          >(oAuth2, (value) => value.toMap()),
      'oAuth2AuthenticationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<OAuth2AuthenticationSettingsContract>,
            List<Map<String, dynamic>>
          >(
            oAuth2AuthenticationSettings,
            (value) =>
                pulumi.Input.encodeList<
                  OAuth2AuthenticationSettingsContract,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'openid':
          ?pulumi.Input.mapOptionalInputValue<
            OpenIdAuthenticationSettingsContract,
            Map<String, dynamic>
          >(openid, (value) => value.toMap()),
      'openidAuthenticationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<OpenIdAuthenticationSettingsContract>,
            List<Map<String, dynamic>>
          >(
            openidAuthenticationSettings,
            (value) =>
                pulumi.Input.encodeList<
                  OpenIdAuthenticationSettingsContract,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oAuth2: pulumi.decodeOptionalObjectInput(
        map['oAuth2'],
        OAuth2AuthenticationSettingsContract.fromMap,
      ),
      oAuth2AuthenticationSettings: pulumi.decodeOptionalInput(
        map['oAuth2AuthenticationSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          OAuth2AuthenticationSettingsContract.fromMap,
        ),
      ),
      openid: pulumi.decodeOptionalObjectInput(
        map['openid'],
        OpenIdAuthenticationSettingsContract.fromMap,
      ),
      openidAuthenticationSettings: pulumi.decodeOptionalInput(
        map['openidAuthenticationSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          OpenIdAuthenticationSettingsContract.fromMap,
        ),
      ),
    );
  }
}
