// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connection_authentication_configuration_oauth2_property_authorization_code_property.dart';
import 'get_connection_authentication_configuration_oauth2_property_oauth2_client_application.dart';
import 'get_connection_authentication_configuration_oauth2_property_oauth2_credential.dart';

class const GetConnectionAuthenticationConfigurationOauth2Property({
  /// Authorization code properties. See `authorizationCodeProperties` Block for details.
  required final pulumi.Input<
    List<
      GetConnectionAuthenticationConfigurationOauth2PropertyAuthorizationCodeProperty
    >
  >
  authorizationCodeProperties,

  /// OAuth2 client application. See `oauth2ClientApplication` Block for details.
  required final pulumi.Input<
    List<
      GetConnectionAuthenticationConfigurationOauth2PropertyOauth2ClientApplication
    >
  >
  oauth2ClientApplications,

  /// OAuth2 credentials. See `oauth2Credentials` Block for details.
  required final pulumi.Input<
    List<GetConnectionAuthenticationConfigurationOauth2PropertyOauth2Credential>
  >
  oauth2Credentials,

  /// OAuth2 grant type.
  required final pulumi.Input<String> oauth2GrantType,

  /// URL of the provider's authentication server used to exchange an authorization code for an access token.
  required final pulumi.Input<String> tokenUrl,

  /// Map of parameters to add to the token request.
  required final pulumi.Input<Map<String, String>> tokenUrlParametersMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationCodeProperties':
          pulumi.Input.mapInputValue<
            List<
              GetConnectionAuthenticationConfigurationOauth2PropertyAuthorizationCodeProperty
            >,
            List<Map<String, dynamic>>
          >(
            authorizationCodeProperties,
            (value) =>
                pulumi.Input.encodeList<
                  GetConnectionAuthenticationConfigurationOauth2PropertyAuthorizationCodeProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'oauth2ClientApplications':
          pulumi.Input.mapInputValue<
            List<
              GetConnectionAuthenticationConfigurationOauth2PropertyOauth2ClientApplication
            >,
            List<Map<String, dynamic>>
          >(
            oauth2ClientApplications,
            (value) =>
                pulumi.Input.encodeList<
                  GetConnectionAuthenticationConfigurationOauth2PropertyOauth2ClientApplication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'oauth2Credentials':
          pulumi.Input.mapInputValue<
            List<
              GetConnectionAuthenticationConfigurationOauth2PropertyOauth2Credential
            >,
            List<Map<String, dynamic>>
          >(
            oauth2Credentials,
            (value) =>
                pulumi.Input.encodeList<
                  GetConnectionAuthenticationConfigurationOauth2PropertyOauth2Credential,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'oauth2GrantType': oauth2GrantType,
      'tokenUrl': tokenUrl,
      'tokenUrlParametersMap': tokenUrlParametersMap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationCodeProperties: pulumi.decodeInput(
        map['authorizationCodeProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConnectionAuthenticationConfigurationOauth2PropertyAuthorizationCodeProperty
              .fromMap,
        ),
      ),
      oauth2ClientApplications: pulumi.decodeInput(
        map['oauth2ClientApplications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConnectionAuthenticationConfigurationOauth2PropertyOauth2ClientApplication
              .fromMap,
        ),
      ),
      oauth2Credentials: pulumi.decodeInput(
        map['oauth2Credentials'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConnectionAuthenticationConfigurationOauth2PropertyOauth2Credential
              .fromMap,
        ),
      ),
      oauth2GrantType: pulumi.decodeInput(
        map['oauth2GrantType'],
        pulumi.decodeString,
      ),
      tokenUrl: pulumi.decodeInput(map['tokenUrl'], pulumi.decodeString),
      tokenUrlParametersMap: pulumi.decodeInput(
        map['tokenUrlParametersMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
