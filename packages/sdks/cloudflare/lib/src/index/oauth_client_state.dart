// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oauth_client_client_uri_verification.dart';

/// Input properties used for looking up and filtering OauthClient resources.
class const OauthClientState({
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// Array of allowed CORS origins.
  final pulumi.Input<List<String>?>? allowedCorsOrigins,

  /// The unique identifier for an OAuth client.
  final pulumi.Input<String?>? clientId,

  /// Human-readable name of the OAuth client.
  final pulumi.Input<String?>? clientName,

  /// The client secret. This is the only time the secret is returned in a response.
  final pulumi.Input<String?>? clientSecret,

  /// URL of the home page of the client.
  final pulumi.Input<String?>? clientUri,

  /// Client URI domain control verification state.
  final pulumi.Input<OauthClientClientUriVerification?>? clientUriVerification,

  /// Timestamp when the OAuth client was created.
  final pulumi.Input<String?>? createdAt,

  /// Array of OAuth grant types the client is allowed to use. `authorizationCode` is required; `refreshToken` may be included optionally.
  final pulumi.Input<List<String>?>? grantTypes,

  /// Indicates whether the client has a rotated secret that has not yet been deleted.
  final pulumi.Input<bool?>? hasRotatedSecret,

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

  /// Timestamp when the OAuth client was promoted to public visibility.
  final pulumi.Input<String?>? promotedAt,

  /// Array of allowed redirect URIs for the client.
  final pulumi.Input<List<String>?>? redirectUris,

  /// Array of OAuth response types the client is allowed to use.
  final pulumi.Input<List<String>?>? responseTypes,

  /// Array of OAuth scopes the client is allowed to request. Colon-delimited scopes are not accepted. Dot-delimited scopes are validated against available OAuth API scopes; simple identity scopes are allowed. Protocol scopes `offlineAccess` and `openid` are added or removed automatically based on `grantTypes` and `responseTypes`.
  final pulumi.Input<List<String>?>? scopes,

  /// The authentication method the client uses at the token endpoint.
  /// Available values: "none", "client*secret*basic", "client*secret*post".
  final pulumi.Input<String?>? tokenEndpointAuthMethod,

  /// URL that points to a terms of service document.
  final pulumi.Input<String?>? tosUri,

  /// Timestamp when the OAuth client was last updated.
  final pulumi.Input<String?>? updatedAt,

  /// Promote the OAuth client from private to public visibility. Only `public` is accepted; demotion to `private` is not supported. Promotion requires a non-empty client name, logo URI, verified client URI host, and at least one non-identity scope.
  /// Available values: "public".
  final pulumi.Input<String?>? visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'allowedCorsOrigins': ?allowedCorsOrigins,
      'clientId': ?clientId,
      'clientName': ?clientName,
      'clientSecret': ?clientSecret,
      'clientUri': ?clientUri,
      'clientUriVerification':
          ?pulumi.Input.mapOptionalInputValue<
            OauthClientClientUriVerification,
            Map<String, dynamic>
          >(clientUriVerification, (value) => value.toMap()),
      'createdAt': ?createdAt,
      'grantTypes': ?grantTypes,
      'hasRotatedSecret': ?hasRotatedSecret,
      'logoUri': ?logoUri,
      'oauthClientId': ?oauthClientId,
      'optionalScopes': ?optionalScopes,
      'policyUri': ?policyUri,
      'postLogoutRedirectUris': ?postLogoutRedirectUris,
      'promotedAt': ?promotedAt,
      'redirectUris': ?redirectUris,
      'responseTypes': ?responseTypes,
      'scopes': ?scopes,
      'tokenEndpointAuthMethod': ?tokenEndpointAuthMethod,
      'tosUri': ?tosUri,
      'updatedAt': ?updatedAt,
      'visibility': ?visibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      allowedCorsOrigins: pulumi.decodeOptionalInput(
        map['allowedCorsOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientName: pulumi.decodeOptionalInput(
        map['clientName'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      clientUri: pulumi.decodeOptionalInput(
        map['clientUri'],
        pulumi.decodeString,
      ),
      clientUriVerification: pulumi.decodeOptionalObjectInput(
        map['clientUriVerification'],
        OauthClientClientUriVerification.fromMap,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      grantTypes: pulumi.decodeOptionalInput(
        map['grantTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hasRotatedSecret: pulumi.decodeOptionalInput(
        map['hasRotatedSecret'],
        pulumi.decodeBool,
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
      promotedAt: pulumi.decodeOptionalInput(
        map['promotedAt'],
        pulumi.decodeString,
      ),
      redirectUris: pulumi.decodeOptionalInput(
        map['redirectUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      responseTypes: pulumi.decodeOptionalInput(
        map['responseTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tokenEndpointAuthMethod: pulumi.decodeOptionalInput(
        map['tokenEndpointAuthMethod'],
        pulumi.decodeString,
      ),
      tosUri: pulumi.decodeOptionalInput(map['tosUri'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      visibility: pulumi.decodeOptionalInput(
        map['visibility'],
        pulumi.decodeString,
      ),
    );
  }
}
