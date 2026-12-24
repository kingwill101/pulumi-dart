// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_config_decrypted_credential_oauth2_client_credentials_token_params.dart';

class const AuthConfigDecryptedCredentialOauth2ClientCredentials({
  /// The client's ID.
  final pulumi.Input<String?>? clientId,

  /// The client's secret.
  final pulumi.Input<String?>? clientSecret,

  /// Represent how to pass parameters to fetch access token Possible values: ["REQUEST_TYPE_UNSPECIFIED", "REQUEST_BODY", "QUERY_PARAMETERS", "ENCODED_HEADER"]
  final pulumi.Input<String?>? requestType,

  /// A space-delimited list of requested scope permissions.
  final pulumi.Input<String?>? scope,

  /// The token endpoint is used by the client to obtain an access token by presenting its authorization grant or refresh token.
  final pulumi.Input<String?>? tokenEndpoint,

  /// Token parameters for the auth request.
  final pulumi.Input<
    AuthConfigDecryptedCredentialOauth2ClientCredentialsTokenParams?
  >?
  tokenParams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'requestType': ?requestType,
      'scope': ?scope,
      'tokenEndpoint': ?tokenEndpoint,
      'tokenParams':
          ?pulumi.Input.mapOptionalInputValue<
            AuthConfigDecryptedCredentialOauth2ClientCredentialsTokenParams,
            Map<String, dynamic>
          >(tokenParams, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      requestType: pulumi.decodeOptionalInput(
        map['requestType'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      tokenEndpoint: pulumi.decodeOptionalInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
      tokenParams: pulumi.decodeOptionalObjectInput(
        map['tokenParams'],
        AuthConfigDecryptedCredentialOauth2ClientCredentialsTokenParams.fromMap,
      ),
    );
  }
}
