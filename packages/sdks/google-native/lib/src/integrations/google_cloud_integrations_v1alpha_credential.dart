// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_auth_token.dart';
import 'google_cloud_integrations_v1alpha_credential_credential_type.dart';
import 'google_cloud_integrations_v1alpha_jwt.dart';
import 'google_cloud_integrations_v1alpha_oauth2_authorization_code.dart';
import 'google_cloud_integrations_v1alpha_oauth2_client_credentials.dart';
import 'google_cloud_integrations_v1alpha_oauth2_resource_owner_credentials.dart';
import 'google_cloud_integrations_v1alpha_oidc_token.dart';
import 'google_cloud_integrations_v1alpha_service_account_credentials.dart';
import 'google_cloud_integrations_v1alpha_username_and_password.dart';

/// Defines parameters for a single, canonical credential.
class const GoogleCloudIntegrationsV1alphaCredential({
  /// Auth token credential
  final pulumi.Input<GoogleCloudIntegrationsV1alphaAuthToken?>? authToken,

  /// Credential type associated with auth config.
  final pulumi.Input<GoogleCloudIntegrationsV1alphaCredentialCredentialType?>?
  credentialType,

  /// JWT credential
  final pulumi.Input<GoogleCloudIntegrationsV1alphaJwt?>? jwt,

  /// The api_key and oauth2_implicit are not covered in v1 and will be picked up once v1 is implemented. ApiKey api_key = 3; OAuth2 authorization code credential
  final pulumi.Input<GoogleCloudIntegrationsV1alphaOAuth2AuthorizationCode?>?
  oauth2AuthorizationCode,

  /// OAuth2Implicit oauth2_implicit = 5; OAuth2 client credentials
  final pulumi.Input<GoogleCloudIntegrationsV1alphaOAuth2ClientCredentials?>?
  oauth2ClientCredentials,

  /// OAuth2 resource owner credentials
  final pulumi.Input<
    GoogleCloudIntegrationsV1alphaOAuth2ResourceOwnerCredentials?
  >?
  oauth2ResourceOwnerCredentials,

  /// Google OIDC ID Token
  final pulumi.Input<GoogleCloudIntegrationsV1alphaOidcToken?>? oidcToken,

  /// Service account credential
  final pulumi.Input<GoogleCloudIntegrationsV1alphaServiceAccountCredentials?>?
  serviceAccountCredentials,

  /// Username and password credential
  final pulumi.Input<GoogleCloudIntegrationsV1alphaUsernameAndPassword?>?
  usernameAndPassword,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authToken':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaAuthToken,
            Map<String, dynamic>
          >(authToken, (value) => value.toMap()),
      'credentialType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaCredentialCredentialType,
            String
          >(credentialType, (value) => value.wireValue),
      'jwt':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaJwt,
            Map<String, dynamic>
          >(jwt, (value) => value.toMap()),
      'oauth2AuthorizationCode':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaOAuth2AuthorizationCode,
            Map<String, dynamic>
          >(oauth2AuthorizationCode, (value) => value.toMap()),
      'oauth2ClientCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaOAuth2ClientCredentials,
            Map<String, dynamic>
          >(oauth2ClientCredentials, (value) => value.toMap()),
      'oauth2ResourceOwnerCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaOAuth2ResourceOwnerCredentials,
            Map<String, dynamic>
          >(oauth2ResourceOwnerCredentials, (value) => value.toMap()),
      'oidcToken':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaOidcToken,
            Map<String, dynamic>
          >(oidcToken, (value) => value.toMap()),
      'serviceAccountCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaServiceAccountCredentials,
            Map<String, dynamic>
          >(serviceAccountCredentials, (value) => value.toMap()),
      'usernameAndPassword':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaUsernameAndPassword,
            Map<String, dynamic>
          >(usernameAndPassword, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authToken: pulumi.decodeOptionalObjectInput(
        map['authToken'],
        GoogleCloudIntegrationsV1alphaAuthToken.fromMap,
      ),
      credentialType: pulumi.decodeEnumOptionalInput(
        map['credentialType'],
        GoogleCloudIntegrationsV1alphaCredentialCredentialType.fromValue,
      ),
      jwt: pulumi.decodeOptionalObjectInput(
        map['jwt'],
        GoogleCloudIntegrationsV1alphaJwt.fromMap,
      ),
      oauth2AuthorizationCode: pulumi.decodeOptionalObjectInput(
        map['oauth2AuthorizationCode'],
        GoogleCloudIntegrationsV1alphaOAuth2AuthorizationCode.fromMap,
      ),
      oauth2ClientCredentials: pulumi.decodeOptionalObjectInput(
        map['oauth2ClientCredentials'],
        GoogleCloudIntegrationsV1alphaOAuth2ClientCredentials.fromMap,
      ),
      oauth2ResourceOwnerCredentials: pulumi.decodeOptionalObjectInput(
        map['oauth2ResourceOwnerCredentials'],
        GoogleCloudIntegrationsV1alphaOAuth2ResourceOwnerCredentials.fromMap,
      ),
      oidcToken: pulumi.decodeOptionalObjectInput(
        map['oidcToken'],
        GoogleCloudIntegrationsV1alphaOidcToken.fromMap,
      ),
      serviceAccountCredentials: pulumi.decodeOptionalObjectInput(
        map['serviceAccountCredentials'],
        GoogleCloudIntegrationsV1alphaServiceAccountCredentials.fromMap,
      ),
      usernameAndPassword: pulumi.decodeOptionalObjectInput(
        map['usernameAndPassword'],
        GoogleCloudIntegrationsV1alphaUsernameAndPassword.fromMap,
      ),
    );
  }
}
