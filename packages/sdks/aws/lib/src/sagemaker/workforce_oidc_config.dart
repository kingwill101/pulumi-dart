// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkforceOidcConfig({
  /// A string to string map of identifiers specific to the custom identity provider (IdP) being used.
  final pulumi.Input<Map<String, String>?>? authenticationRequestExtraParams,

  /// The OIDC IdP authorization endpoint used to configure your private workforce.
  required final pulumi.Input<String> authorizationEndpoint,

  /// The OIDC IdP client ID used to configure your private workforce.
  required final pulumi.Input<String> clientId,

  /// The OIDC IdP client secret used to configure your private workforce.
  required final pulumi.Input<String> clientSecret,

  /// The OIDC IdP issuer used to configure your private workforce.
  required final pulumi.Input<String> issuer,

  /// The OIDC IdP JSON Web Key Set (Jwks) URI used to configure your private workforce.
  required final pulumi.Input<String> jwksUri,

  /// The OIDC IdP logout endpoint used to configure your private workforce.
  required final pulumi.Input<String> logoutEndpoint,

  /// An array of string identifiers used to refer to the specific pieces of user data or claims that the client application wants to access.
  final pulumi.Input<String?>? scope,

  /// The OIDC IdP token endpoint used to configure your private workforce.
  required final pulumi.Input<String> tokenEndpoint,

  /// The OIDC IdP user information endpoint used to configure your private workforce.
  required final pulumi.Input<String> userInfoEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationRequestExtraParams': ?authenticationRequestExtraParams,
      'authorizationEndpoint': authorizationEndpoint,
      'clientId': clientId,
      'clientSecret': clientSecret,
      'issuer': issuer,
      'jwksUri': jwksUri,
      'logoutEndpoint': logoutEndpoint,
      'scope': ?scope,
      'tokenEndpoint': tokenEndpoint,
      'userInfoEndpoint': userInfoEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationRequestExtraParams: pulumi.decodeOptionalInput(
        map['authenticationRequestExtraParams'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      authorizationEndpoint: pulumi.decodeInput(
        map['authorizationEndpoint'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      jwksUri: pulumi.decodeInput(map['jwksUri'], pulumi.decodeString),
      logoutEndpoint: pulumi.decodeInput(
        map['logoutEndpoint'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      tokenEndpoint: pulumi.decodeInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
      userInfoEndpoint: pulumi.decodeInput(
        map['userInfoEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
