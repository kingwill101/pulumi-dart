// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oauth2_authentication_settings_contract_response.dart';
import 'open_id_authentication_settings_contract_response.dart';

/// API Authentication Settings.
class const AuthenticationSettingsContractResponse({
  /// OAuth2 Authentication settings
  final pulumi.Input<OAuth2AuthenticationSettingsContractResponse?>? oAuth2,

  /// Collection of OAuth2 authentication settings included into this API.
  final pulumi.Input<List<OAuth2AuthenticationSettingsContractResponse>?>?
  oAuth2AuthenticationSettings,

  /// OpenID Connect Authentication Settings
  final pulumi.Input<OpenIdAuthenticationSettingsContractResponse?>? openid,

  /// Collection of Open ID Connect authentication settings included into this API.
  final pulumi.Input<List<OpenIdAuthenticationSettingsContractResponse>?>?
  openidAuthenticationSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oAuth2':
          ?pulumi.Input.mapOptionalInputValue<
            OAuth2AuthenticationSettingsContractResponse,
            Map<String, dynamic>
          >(oAuth2, (value) => value.toMap()),
      'oAuth2AuthenticationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<OAuth2AuthenticationSettingsContractResponse>,
            List<Map<String, dynamic>>
          >(
            oAuth2AuthenticationSettings,
            (value) =>
                pulumi.Input.encodeList<
                  OAuth2AuthenticationSettingsContractResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'openid':
          ?pulumi.Input.mapOptionalInputValue<
            OpenIdAuthenticationSettingsContractResponse,
            Map<String, dynamic>
          >(openid, (value) => value.toMap()),
      'openidAuthenticationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<OpenIdAuthenticationSettingsContractResponse>,
            List<Map<String, dynamic>>
          >(
            openidAuthenticationSettings,
            (value) =>
                pulumi.Input.encodeList<
                  OpenIdAuthenticationSettingsContractResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oAuth2: pulumi.decodeOptionalObjectInput(
        map['oAuth2'],
        OAuth2AuthenticationSettingsContractResponse.fromMap,
      ),
      oAuth2AuthenticationSettings: pulumi.decodeOptionalInput(
        map['oAuth2AuthenticationSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          OAuth2AuthenticationSettingsContractResponse.fromMap,
        ),
      ),
      openid: pulumi.decodeOptionalObjectInput(
        map['openid'],
        OpenIdAuthenticationSettingsContractResponse.fromMap,
      ),
      openidAuthenticationSettings: pulumi.decodeOptionalInput(
        map['openidAuthenticationSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          OpenIdAuthenticationSettingsContractResponse.fromMap,
        ),
      ),
    );
  }
}
