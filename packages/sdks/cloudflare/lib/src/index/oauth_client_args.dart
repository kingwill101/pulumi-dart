// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_oauth_client_oauth_client_args_doc}
/// The set of arguments for OauthClient.
/// {@endtemplate}
/// {@macro pulumi_index_oauth_client_oauth_client_args_doc}
class const OauthClientArgs({
  /// Account identifier tag.
  required final pulumi.Input<String> accountId,

  /// Array of allowed CORS origins.
  final pulumi.Input<List<String>?>? allowedCorsOrigins,

  /// Human-readable name of the OAuth client.
  required final pulumi.Input<String> clientName,

  /// URL of the home page of the client.
  final pulumi.Input<String?>? clientUri,

  /// Array of OAuth grant types the client is allowed to use. `authorizationCode` is required; `refreshToken` may be included optionally.
  required final pulumi.Input<List<String>> grantTypes,

  /// URL of the client's logo.
  final pulumi.Input<String?>? logoUri,

  /// The unique identifier for an OAuth client.
  final pulumi.Input<String?>? oauthClientId,

  /// Scopes that the authorizing user may decline during consent. Each value must also appear in `scopes`. The scopes `openid`, `offline`, and `offlineAccess` cannot be optional.
  final pulumi.Input<List<String>?>? optionalScopes,

  /// URL that points to a privacy policy document.
  final pulumi.Input<String?>? policyUri,

  /// Array of allowed post-logout redirect URIs.
  final pulumi.Input<List<String>?>? postLogoutRedirectUris,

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
  final pulumi.Input<String?>? tosUri,

  /// Promote the OAuth client from private to public visibility. Only `public` is accepted; demotion to `private` is not supported. Promotion requires a non-empty client name, logo URI, verified client URI host, and at least one non-identity scope.
  /// Available values: "public".
  final pulumi.Input<String?>? visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'allowedCorsOrigins': ?allowedCorsOrigins,
      'clientName': clientName,
      'clientUri': ?clientUri,
      'grantTypes': grantTypes,
      'logoUri': ?logoUri,
      'oauthClientId': ?oauthClientId,
      'optionalScopes': ?optionalScopes,
      'policyUri': ?policyUri,
      'postLogoutRedirectUris': ?postLogoutRedirectUris,
      'redirectUris': redirectUris,
      'responseTypes': responseTypes,
      'scopes': scopes,
      'tokenEndpointAuthMethod': tokenEndpointAuthMethod,
      'tosUri': ?tosUri,
      'visibility': ?visibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      allowedCorsOrigins: pulumi.decodeOptionalInput(
        map['allowedCorsOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientName: pulumi.decodeInput(map['clientName'], pulumi.decodeString),
      clientUri: pulumi.decodeOptionalInput(
        map['clientUri'],
        pulumi.decodeString,
      ),
      grantTypes: pulumi.decodeInput(
        map['grantTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logoUri: pulumi.decodeOptionalInput(map['logoUri'], pulumi.decodeString),
      oauthClientId: pulumi.decodeOptionalInput(
        map['oauthClientId'],
        pulumi.decodeString,
      ),
      optionalScopes: pulumi.decodeOptionalInput(
        map['optionalScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      policyUri: pulumi.decodeOptionalInput(
        map['policyUri'],
        pulumi.decodeString,
      ),
      postLogoutRedirectUris: pulumi.decodeOptionalInput(
        map['postLogoutRedirectUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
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
      tosUri: pulumi.decodeOptionalInput(map['tosUri'], pulumi.decodeString),
      visibility: pulumi.decodeOptionalInput(
        map['visibility'],
        pulumi.decodeString,
      ),
    );
  }
}
