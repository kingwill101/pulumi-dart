// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'jwt_location.dart';

/// Configuration for an authentication provider, including support for [JSON Web Token (JWT)](https://tools.ietf.org/html/draft-ietf-oauth-json-web-token-32).
class const AuthProvider({
  /// The list of JWT [audiences](https://tools.ietf.org/html/draft-ietf-oauth-json-web-token-32#section-4.1.3). that are allowed to access. A JWT containing any of these audiences will be accepted. When this setting is absent, JWTs with audiences: - "https://[service.name]/[google.protobuf.Api.name]" - "https://[service.name]/" will be accepted. For example, if no audiences are in the setting, LibraryService API will accept JWTs with the following audiences: - https://library-example.googleapis.com/google.example.library.v1.LibraryService - https://library-example.googleapis.com/ Example: audiences: bookstore_android.apps.googleusercontent.com, bookstore_web.apps.googleusercontent.com
  final pulumi.Input<String?>? audiences,

  /// Redirect URL if JWT token is required but not present or is expired. Implement authorizationUrl of securityDefinitions in OpenAPI spec.
  final pulumi.Input<String?>? authorizationUrl,

  /// The unique identifier of the auth provider. It will be referred to by `AuthRequirement.provider_id`. Example: "bookstore_auth".
  final pulumi.Input<String?>? id,

  /// Identifies the principal that issued the JWT. See https://tools.ietf.org/html/draft-ietf-oauth-json-web-token-32#section-4.1.1 Usually a URL or an email address. Example: https://securetoken.google.com Example: 1234567-compute@developer.gserviceaccount.com
  final pulumi.Input<String?>? issuer,

  /// URL of the provider's public key set to validate signature of the JWT. See [OpenID Discovery](https://openid.net/specs/openid-connect-discovery-1_0.html#ProviderMetadata). Optional if the key set document: - can be retrieved from [OpenID Discovery](https://openid.net/specs/openid-connect-discovery-1_0.html) of the issuer. - can be inferred from the email domain of the issuer (e.g. a Google service account). Example: https://www.googleapis.com/oauth2/v1/certs
  final pulumi.Input<String?>? jwksUri,

  /// Defines the locations to extract the JWT. For now it is only used by the Cloud Endpoints to store the OpenAPI extension [x-google-jwt-locations] (https://cloud.google.com/endpoints/docs/openapi/openapi-extensions#x-google-jwt-locations) JWT locations can be one of HTTP headers, URL query parameters or cookies. The rule is that the first match wins. If not specified, default to use following 3 locations: 1) Authorization: Bearer 2) x-goog-iap-jwt-assertion 3) access_token query parameter Default locations can be specified as followings: jwt_locations: - header: Authorization value_prefix: "Bearer " - header: x-goog-iap-jwt-assertion - query: access_token
  final pulumi.Input<List<JwtLocation>?>? jwtLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audiences': ?audiences,
      'authorizationUrl': ?authorizationUrl,
      'id': ?id,
      'issuer': ?issuer,
      'jwksUri': ?jwksUri,
      'jwtLocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<JwtLocation>,
            List<Map<String, dynamic>>
          >(
            jwtLocations,
            (value) =>
                pulumi.Input.encodeList<JwtLocation, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audiences: pulumi.decodeOptionalInput(
        map['audiences'],
        pulumi.decodeString,
      ),
      authorizationUrl: pulumi.decodeOptionalInput(
        map['authorizationUrl'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
      jwksUri: pulumi.decodeOptionalInput(map['jwksUri'], pulumi.decodeString),
      jwtLocations: pulumi.decodeOptionalInput(
        map['jwtLocations'],
        (value) => pulumi.decodeObjectList(value, JwtLocation.fromMap),
      ),
    );
  }
}
