// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_auth_token_response.dart';
import 'google_cloud_integrations_v1alpha_jwt_response.dart';
import 'google_cloud_integrations_v1alpha_oauth2_authorization_code_response.dart';
import 'google_cloud_integrations_v1alpha_oauth2_client_credentials_response.dart';
import 'google_cloud_integrations_v1alpha_oauth2_resource_owner_credentials_response.dart';
import 'google_cloud_integrations_v1alpha_oidc_token_response.dart';
import 'google_cloud_integrations_v1alpha_service_account_credentials_response.dart';
import 'google_cloud_integrations_v1alpha_username_and_password_response.dart';

/// Defines parameters for a single, canonical credential.
class const GoogleCloudIntegrationsV1alphaCredentialResponse({
  /// Auth token credential
  required final pulumi.Input<GoogleCloudIntegrationsV1alphaAuthTokenResponse>
  authToken,

  /// Credential type associated with auth config.
  required final pulumi.Input<String> credentialType,

  /// JWT credential
  required final pulumi.Input<GoogleCloudIntegrationsV1alphaJwtResponse> jwt,

  /// The api_key and oauth2_implicit are not covered in v1 and will be picked up once v1 is implemented. ApiKey api_key = 3; OAuth2 authorization code credential
  required final pulumi.Input<
    GoogleCloudIntegrationsV1alphaOAuth2AuthorizationCodeResponse
  >
  oauth2AuthorizationCode,

  /// OAuth2Implicit oauth2_implicit = 5; OAuth2 client credentials
  required final pulumi.Input<
    GoogleCloudIntegrationsV1alphaOAuth2ClientCredentialsResponse
  >
  oauth2ClientCredentials,

  /// OAuth2 resource owner credentials
  required final pulumi.Input<
    GoogleCloudIntegrationsV1alphaOAuth2ResourceOwnerCredentialsResponse
  >
  oauth2ResourceOwnerCredentials,

  /// Google OIDC ID Token
  required final pulumi.Input<GoogleCloudIntegrationsV1alphaOidcTokenResponse>
  oidcToken,

  /// Service account credential
  required final pulumi.Input<
    GoogleCloudIntegrationsV1alphaServiceAccountCredentialsResponse
  >
  serviceAccountCredentials,

  /// Username and password credential
  required final pulumi.Input<
    GoogleCloudIntegrationsV1alphaUsernameAndPasswordResponse
  >
  usernameAndPassword,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authToken':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaAuthTokenResponse,
            Map<String, dynamic>
          >(authToken, (value) => value.toMap()),
      'credentialType': credentialType,
      'jwt':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaJwtResponse,
            Map<String, dynamic>
          >(jwt, (value) => value.toMap()),
      'oauth2AuthorizationCode':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaOAuth2AuthorizationCodeResponse,
            Map<String, dynamic>
          >(oauth2AuthorizationCode, (value) => value.toMap()),
      'oauth2ClientCredentials':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaOAuth2ClientCredentialsResponse,
            Map<String, dynamic>
          >(oauth2ClientCredentials, (value) => value.toMap()),
      'oauth2ResourceOwnerCredentials':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaOAuth2ResourceOwnerCredentialsResponse,
            Map<String, dynamic>
          >(oauth2ResourceOwnerCredentials, (value) => value.toMap()),
      'oidcToken':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaOidcTokenResponse,
            Map<String, dynamic>
          >(oidcToken, (value) => value.toMap()),
      'serviceAccountCredentials':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaServiceAccountCredentialsResponse,
            Map<String, dynamic>
          >(serviceAccountCredentials, (value) => value.toMap()),
      'usernameAndPassword':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaUsernameAndPasswordResponse,
            Map<String, dynamic>
          >(usernameAndPassword, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authToken: pulumi.decodeObjectInput(
        map['authToken'],
        GoogleCloudIntegrationsV1alphaAuthTokenResponse.fromMap,
      ),
      credentialType: pulumi.decodeInput(
        map['credentialType'],
        pulumi.decodeString,
      ),
      jwt: pulumi.decodeObjectInput(
        map['jwt'],
        GoogleCloudIntegrationsV1alphaJwtResponse.fromMap,
      ),
      oauth2AuthorizationCode: pulumi.decodeObjectInput(
        map['oauth2AuthorizationCode'],
        GoogleCloudIntegrationsV1alphaOAuth2AuthorizationCodeResponse.fromMap,
      ),
      oauth2ClientCredentials: pulumi.decodeObjectInput(
        map['oauth2ClientCredentials'],
        GoogleCloudIntegrationsV1alphaOAuth2ClientCredentialsResponse.fromMap,
      ),
      oauth2ResourceOwnerCredentials: pulumi.decodeObjectInput(
        map['oauth2ResourceOwnerCredentials'],
        GoogleCloudIntegrationsV1alphaOAuth2ResourceOwnerCredentialsResponse
            .fromMap,
      ),
      oidcToken: pulumi.decodeObjectInput(
        map['oidcToken'],
        GoogleCloudIntegrationsV1alphaOidcTokenResponse.fromMap,
      ),
      serviceAccountCredentials: pulumi.decodeObjectInput(
        map['serviceAccountCredentials'],
        GoogleCloudIntegrationsV1alphaServiceAccountCredentialsResponse.fromMap,
      ),
      usernameAndPassword: pulumi.decodeObjectInput(
        map['usernameAndPassword'],
        GoogleCloudIntegrationsV1alphaUsernameAndPasswordResponse.fromMap,
      ),
    );
  }
}
