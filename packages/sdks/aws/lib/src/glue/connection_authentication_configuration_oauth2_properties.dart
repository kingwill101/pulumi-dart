// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_authentication_configuration_oauth2_properties_authorization_code_properties.dart';
import 'connection_authentication_configuration_oauth2_properties_oauth2_client_application.dart';
import 'connection_authentication_configuration_oauth2_properties_oauth2_credentials.dart';

class const ConnectionAuthenticationConfigurationOauth2Properties({
  /// Authorization code properties. See `authorizationCodeProperties` below.
  final pulumi.Input<
    ConnectionAuthenticationConfigurationOauth2PropertiesAuthorizationCodeProperties?
  >?
  authorizationCodeProperties,

  /// OAuth2 client application details. See `oauth2ClientApplication` below.
  final pulumi.Input<
    ConnectionAuthenticationConfigurationOauth2PropertiesOauth2ClientApplication?
  >?
  oauth2ClientApplication,

  /// OAuth2 credentials. See `oauth2Credentials` below.
  final pulumi.Input<
    ConnectionAuthenticationConfigurationOauth2PropertiesOauth2Credentials?
  >?
  oauth2Credentials,

  /// OAuth2 grant type. Valid values: `AUTHORIZATION_CODE`, `CLIENT_CREDENTIALS`, `JWT_BEARER`.
  final pulumi.Input<String?>? oauth2GrantType,

  /// Token URL for OAuth2 authentication.
  final pulumi.Input<String?>? tokenUrl,

  /// Map of additional parameters for the token URL.
  final pulumi.Input<Map<String, String>?>? tokenUrlParametersMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationCodeProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAuthenticationConfigurationOauth2PropertiesAuthorizationCodeProperties,
            Map<String, dynamic>
          >(authorizationCodeProperties, (value) => value.toMap()),
      'oauth2ClientApplication':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAuthenticationConfigurationOauth2PropertiesOauth2ClientApplication,
            Map<String, dynamic>
          >(oauth2ClientApplication, (value) => value.toMap()),
      'oauth2Credentials':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAuthenticationConfigurationOauth2PropertiesOauth2Credentials,
            Map<String, dynamic>
          >(oauth2Credentials, (value) => value.toMap()),
      'oauth2GrantType': ?oauth2GrantType,
      'tokenUrl': ?tokenUrl,
      'tokenUrlParametersMap': ?tokenUrlParametersMap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationCodeProperties: pulumi.decodeOptionalObjectInput(
        map['authorizationCodeProperties'],
        ConnectionAuthenticationConfigurationOauth2PropertiesAuthorizationCodeProperties
            .fromMap,
      ),
      oauth2ClientApplication: pulumi.decodeOptionalObjectInput(
        map['oauth2ClientApplication'],
        ConnectionAuthenticationConfigurationOauth2PropertiesOauth2ClientApplication
            .fromMap,
      ),
      oauth2Credentials: pulumi.decodeOptionalObjectInput(
        map['oauth2Credentials'],
        ConnectionAuthenticationConfigurationOauth2PropertiesOauth2Credentials
            .fromMap,
      ),
      oauth2GrantType: pulumi.decodeOptionalInput(
        map['oauth2GrantType'],
        pulumi.decodeString,
      ),
      tokenUrl: pulumi.decodeOptionalInput(
        map['tokenUrl'],
        pulumi.decodeString,
      ),
      tokenUrlParametersMap: pulumi.decodeOptionalInput(
        map['tokenUrlParametersMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
