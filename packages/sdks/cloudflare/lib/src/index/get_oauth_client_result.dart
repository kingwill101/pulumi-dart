// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_oauth_client_client_uri_verification.dart';

/// Result data returned by getOauthClient.
class const GetOauthClientResult({
  /// Account identifier tag.
  final String? accountId,

  /// Array of allowed CORS origins.
  final List<String>? allowedCorsOrigins,

  /// The unique identifier for an OAuth client.
  final String? clientId,

  /// Human-readable name of the OAuth client.
  final String? clientName,

  /// URL of the home page of the client.
  final String? clientUri,

  /// Client URI domain control verification state.
  final GetOauthClientClientUriVerification? clientUriVerification,

  /// Timestamp when the OAuth client was created.
  final String? createdAt,

  /// Array of OAuth grant types the client is allowed to use. `authorizationCode` is required; `refreshToken` may be included optionally.
  final List<String>? grantTypes,

  /// Indicates whether the client has a rotated secret that has not yet been deleted.
  final bool? hasRotatedSecret,

  /// URL of the client's logo.
  final String? logoUri,

  /// The unique identifier for an OAuth client.
  final String? oauthClientId,

  /// Scopes that the authorizing user may decline during consent. Each value must also appear in `scopes`. The scopes `openid`, `offline`, and `offlineAccess` cannot be optional.
  final List<String>? optionalScopes,

  /// URL that points to a privacy policy document.
  final String? policyUri,

  /// Array of allowed post-logout redirect URIs.
  final List<String>? postLogoutRedirectUris,

  /// Timestamp when the OAuth client was promoted to public visibility.
  final String? promotedAt,

  /// Array of allowed redirect URIs for the client.
  final List<String>? redirectUris,

  /// Array of OAuth response types the client is allowed to use.
  final List<String>? responseTypes,

  /// Array of OAuth scopes the client is allowed to request. Colon-delimited scopes are not accepted. Dot-delimited scopes are validated against available OAuth API scopes; simple identity scopes are allowed. Protocol scopes `offlineAccess` and `openid` are added or removed automatically based on `grantTypes` and `responseTypes`.
  final List<String>? scopes,

  /// The authentication method the client uses at the token endpoint.
  /// Available values: "none", "client*secret*basic", "client*secret*post".
  final String? tokenEndpointAuthMethod,

  /// URL that points to a terms of service document.
  final String? tosUri,

  /// Timestamp when the OAuth client was last updated.
  final String? updatedAt,

  /// Visibility of the OAuth client.
  /// Available values: "public", "private".
  final String? visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'allowedCorsOrigins': ?allowedCorsOrigins,
      'clientId': ?clientId,
      'clientName': ?clientName,
      'clientUri': ?clientUri,
      'clientUriVerification': ?clientUriVerification?.toMap(),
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
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      allowedCorsOrigins: pulumi.decodeOptional(
        map['allowedCorsOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientId: pulumi.decodeOptional(map['clientId'], pulumi.decodeString),
      clientName: pulumi.decodeOptional(map['clientName'], pulumi.decodeString),
      clientUri: pulumi.decodeOptional(map['clientUri'], pulumi.decodeString),
      clientUriVerification: pulumi.decodeNullableObject(
        map['clientUriVerification'],
        GetOauthClientClientUriVerification.fromMap,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      grantTypes: pulumi.decodeOptional(
        map['grantTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hasRotatedSecret: pulumi.decodeOptional(
        map['hasRotatedSecret'],
        pulumi.decodeBool,
      ),
      logoUri: pulumi.decodeOptional(map['logoUri'], pulumi.decodeString),
      oauthClientId: pulumi.decodeOptional(
        map['oauthClientId'],
        pulumi.decodeString,
      ),
      optionalScopes: pulumi.decodeOptional(
        map['optionalScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      policyUri: pulumi.decodeOptional(map['policyUri'], pulumi.decodeString),
      postLogoutRedirectUris: pulumi.decodeOptional(
        map['postLogoutRedirectUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      promotedAt: pulumi.decodeOptional(map['promotedAt'], pulumi.decodeString),
      redirectUris: pulumi.decodeOptional(
        map['redirectUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      responseTypes: pulumi.decodeOptional(
        map['responseTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scopes: pulumi.decodeOptional(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tokenEndpointAuthMethod: pulumi.decodeOptional(
        map['tokenEndpointAuthMethod'],
        pulumi.decodeString,
      ),
      tosUri: pulumi.decodeOptional(map['tosUri'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      visibility: pulumi.decodeOptional(map['visibility'], pulumi.decodeString),
    );
  }
}
