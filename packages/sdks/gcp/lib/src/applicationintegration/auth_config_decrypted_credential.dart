// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_config_decrypted_credential_auth_token.dart';
import 'auth_config_decrypted_credential_jwt.dart';
import 'auth_config_decrypted_credential_oauth2_authorization_code.dart';
import 'auth_config_decrypted_credential_oauth2_client_credentials.dart';
import 'auth_config_decrypted_credential_oidc_token.dart';
import 'auth_config_decrypted_credential_service_account_credentials.dart';
import 'auth_config_decrypted_credential_username_and_password.dart';

class const AuthConfigDecryptedCredential({
  /// Auth token credential.
  /// Structure is documented below.
  final pulumi.Input<AuthConfigDecryptedCredentialAuthToken?>? authToken,

  /// Credential type associated with auth configs.
  required final pulumi.Input<String> credentialType,

  /// JWT credential.
  /// Structure is documented below.
  final pulumi.Input<AuthConfigDecryptedCredentialJwt?>? jwt,

  /// OAuth2 authorization code credential.
  /// Structure is documented below.
  final pulumi.Input<AuthConfigDecryptedCredentialOauth2AuthorizationCode?>?
  oauth2AuthorizationCode,

  /// OAuth2 client credentials.
  /// Structure is documented below.
  final pulumi.Input<AuthConfigDecryptedCredentialOauth2ClientCredentials?>?
  oauth2ClientCredentials,

  /// Google OIDC ID Token.
  /// Structure is documented below.
  final pulumi.Input<AuthConfigDecryptedCredentialOidcToken?>? oidcToken,

  /// Service account credential.
  /// Structure is documented below.
  final pulumi.Input<AuthConfigDecryptedCredentialServiceAccountCredentials?>?
  serviceAccountCredentials,

  /// Username and password credential.
  /// Structure is documented below.
  final pulumi.Input<AuthConfigDecryptedCredentialUsernameAndPassword?>?
  usernameAndPassword,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authToken':
          ?pulumi.Input.mapOptionalInputValue<
            AuthConfigDecryptedCredentialAuthToken,
            Map<String, dynamic>
          >(authToken, (value) => value.toMap()),
      'credentialType': credentialType,
      'jwt':
          ?pulumi.Input.mapOptionalInputValue<
            AuthConfigDecryptedCredentialJwt,
            Map<String, dynamic>
          >(jwt, (value) => value.toMap()),
      'oauth2AuthorizationCode':
          ?pulumi.Input.mapOptionalInputValue<
            AuthConfigDecryptedCredentialOauth2AuthorizationCode,
            Map<String, dynamic>
          >(oauth2AuthorizationCode, (value) => value.toMap()),
      'oauth2ClientCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            AuthConfigDecryptedCredentialOauth2ClientCredentials,
            Map<String, dynamic>
          >(oauth2ClientCredentials, (value) => value.toMap()),
      'oidcToken':
          ?pulumi.Input.mapOptionalInputValue<
            AuthConfigDecryptedCredentialOidcToken,
            Map<String, dynamic>
          >(oidcToken, (value) => value.toMap()),
      'serviceAccountCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            AuthConfigDecryptedCredentialServiceAccountCredentials,
            Map<String, dynamic>
          >(serviceAccountCredentials, (value) => value.toMap()),
      'usernameAndPassword':
          ?pulumi.Input.mapOptionalInputValue<
            AuthConfigDecryptedCredentialUsernameAndPassword,
            Map<String, dynamic>
          >(usernameAndPassword, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authToken: pulumi.decodeOptionalObjectInput(
        map['authToken'],
        AuthConfigDecryptedCredentialAuthToken.fromMap,
      ),
      credentialType: pulumi.decodeInput(
        map['credentialType'],
        pulumi.decodeString,
      ),
      jwt: pulumi.decodeOptionalObjectInput(
        map['jwt'],
        AuthConfigDecryptedCredentialJwt.fromMap,
      ),
      oauth2AuthorizationCode: pulumi.decodeOptionalObjectInput(
        map['oauth2AuthorizationCode'],
        AuthConfigDecryptedCredentialOauth2AuthorizationCode.fromMap,
      ),
      oauth2ClientCredentials: pulumi.decodeOptionalObjectInput(
        map['oauth2ClientCredentials'],
        AuthConfigDecryptedCredentialOauth2ClientCredentials.fromMap,
      ),
      oidcToken: pulumi.decodeOptionalObjectInput(
        map['oidcToken'],
        AuthConfigDecryptedCredentialOidcToken.fromMap,
      ),
      serviceAccountCredentials: pulumi.decodeOptionalObjectInput(
        map['serviceAccountCredentials'],
        AuthConfigDecryptedCredentialServiceAccountCredentials.fromMap,
      ),
      usernameAndPassword: pulumi.decodeOptionalObjectInput(
        map['usernameAndPassword'],
        AuthConfigDecryptedCredentialUsernameAndPassword.fromMap,
      ),
    );
  }
}
