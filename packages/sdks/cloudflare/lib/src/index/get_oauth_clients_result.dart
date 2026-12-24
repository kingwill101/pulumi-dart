// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_oauth_clients_result_client_uri_verification.dart';

class const GetOauthClientsResult({
  /// Array of allowed CORS origins.
  required final pulumi.Input<List<String>> allowedCorsOrigins,

  /// The unique identifier for an OAuth client.
  required final pulumi.Input<String> clientId,

  /// Human-readable name of the OAuth client.
  required final pulumi.Input<String> clientName,

  /// URL of the home page of the client.
  required final pulumi.Input<String> clientUri,

  /// Client URI domain control verification state.
  required final pulumi.Input<GetOauthClientsResultClientUriVerification>
  clientUriVerification,

  /// Timestamp when the OAuth client was created.
  required final pulumi.Input<String> createdAt,

  /// Array of OAuth grant types the client is allowed to use. `authorizationCode` is required; `refreshToken` may be included optionally.
  required final pulumi.Input<List<String>> grantTypes,

  /// Indicates whether the client has a rotated secret that has not yet been deleted.
  required final pulumi.Input<bool> hasRotatedSecret,

  /// URL of the client's logo.
  required final pulumi.Input<String> logoUri,

  /// Scopes that the authorizing user may decline during consent. Each value must also appear in `scopes`. The scopes `openid`, `offline`, and `offlineAccess` cannot be optional.
  required final pulumi.Input<List<String>> optionalScopes,

  /// URL that points to a privacy policy document.
  required final pulumi.Input<String> policyUri,

  /// Array of allowed post-logout redirect URIs.
  required final pulumi.Input<List<String>> postLogoutRedirectUris,

  /// Timestamp when the OAuth client was promoted to public visibility.
  required final pulumi.Input<String> promotedAt,

  /// Array of allowed redirect URIs for the client.
  required final pulumi.Input<List<String>> redirectUris,

  /// Array of OAuth response types the client is allowed to use.
  required final pulumi.Input<List<String>> responseTypes,

  /// Array of OAuth scopes the client is allowed to request. Colon-delimited scopes are not accepted. Dot-delimited scopes are validated against available OAuth API scopes; simple identity scopes are allowed. Protocol scopes `offlineAccess` and `openid` are added or removed automatically based on `grantTypes` and `responseTypes`.
  required final pulumi.Input<List<String>> scopes,

  /// The authentication method the client uses at the token endpoint.
  /// Available values: "none", "client*secret*basic", "client*secret*post".
  required final pulumi.Input<String> tokenEndpointAuthMethod,

  /// URL that points to a terms of service document.
  required final pulumi.Input<String> tosUri,

  /// Timestamp when the OAuth client was last updated.
  required final pulumi.Input<String> updatedAt,

  /// Visibility of the OAuth client.
  /// Available values: "public", "private".
  required final pulumi.Input<String> visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedCorsOrigins': allowedCorsOrigins,
      'clientId': clientId,
      'clientName': clientName,
      'clientUri': clientUri,
      'clientUriVerification':
          pulumi.Input.mapInputValue<
            GetOauthClientsResultClientUriVerification,
            Map<String, dynamic>
          >(clientUriVerification, (value) => value.toMap()),
      'createdAt': createdAt,
      'grantTypes': grantTypes,
      'hasRotatedSecret': hasRotatedSecret,
      'logoUri': logoUri,
      'optionalScopes': optionalScopes,
      'policyUri': policyUri,
      'postLogoutRedirectUris': postLogoutRedirectUris,
      'promotedAt': promotedAt,
      'redirectUris': redirectUris,
      'responseTypes': responseTypes,
      'scopes': scopes,
      'tokenEndpointAuthMethod': tokenEndpointAuthMethod,
      'tosUri': tosUri,
      'updatedAt': updatedAt,
      'visibility': visibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedCorsOrigins: pulumi.decodeInput(
        map['allowedCorsOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientName: pulumi.decodeInput(map['clientName'], pulumi.decodeString),
      clientUri: pulumi.decodeInput(map['clientUri'], pulumi.decodeString),
      clientUriVerification: pulumi.decodeObjectInput(
        map['clientUriVerification'],
        GetOauthClientsResultClientUriVerification.fromMap,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      grantTypes: pulumi.decodeInput(
        map['grantTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hasRotatedSecret: pulumi.decodeInput(
        map['hasRotatedSecret'],
        pulumi.decodeBool,
      ),
      logoUri: pulumi.decodeInput(map['logoUri'], pulumi.decodeString),
      optionalScopes: pulumi.decodeInput(
        map['optionalScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      policyUri: pulumi.decodeInput(map['policyUri'], pulumi.decodeString),
      postLogoutRedirectUris: pulumi.decodeInput(
        map['postLogoutRedirectUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      promotedAt: pulumi.decodeInput(map['promotedAt'], pulumi.decodeString),
      redirectUris: pulumi.decodeInput(
        map['redirectUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      responseTypes: pulumi.decodeInput(
        map['responseTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tokenEndpointAuthMethod: pulumi.decodeInput(
        map['tokenEndpointAuthMethod'],
        pulumi.decodeString,
      ),
      tosUri: pulumi.decodeInput(map['tosUri'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      visibility: pulumi.decodeInput(map['visibility'], pulumi.decodeString),
    );
  }
}
