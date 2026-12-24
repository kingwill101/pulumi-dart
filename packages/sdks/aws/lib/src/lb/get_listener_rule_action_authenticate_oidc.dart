// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetListenerRuleActionAuthenticateOidc({
  /// Set of additional parameters for the request.
  /// Detailed below.
  required final pulumi.Input<Map<String, String>>
  authenticationRequestExtraParams,

  /// The authorization endpoint of the IdP.
  required final pulumi.Input<String> authorizationEndpoint,

  /// OAuth 2.0 client identifier.
  required final pulumi.Input<String> clientId,

  /// Issuer of the JWT.
  required final pulumi.Input<String> issuer,

  /// Behavior when the client is not authenticated.
  required final pulumi.Input<String> onUnauthenticatedRequest,

  /// Set of user claims requested.
  required final pulumi.Input<String> scope,

  /// Name of the cookie used to maintain session information.
  required final pulumi.Input<String> sessionCookieName,

  /// Maximum duration of the authentication session in seconds.
  required final pulumi.Input<int> sessionTimeout,

  /// The token endpoint of the IdP.
  required final pulumi.Input<String> tokenEndpoint,

  /// The user info endpoint of the IdP.
  required final pulumi.Input<String> userInfoEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationRequestExtraParams': authenticationRequestExtraParams,
      'authorizationEndpoint': authorizationEndpoint,
      'clientId': clientId,
      'issuer': issuer,
      'onUnauthenticatedRequest': onUnauthenticatedRequest,
      'scope': scope,
      'sessionCookieName': sessionCookieName,
      'sessionTimeout': sessionTimeout,
      'tokenEndpoint': tokenEndpoint,
      'userInfoEndpoint': userInfoEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationRequestExtraParams: pulumi.decodeInput(
        map['authenticationRequestExtraParams'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      authorizationEndpoint: pulumi.decodeInput(
        map['authorizationEndpoint'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      onUnauthenticatedRequest: pulumi.decodeInput(
        map['onUnauthenticatedRequest'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      sessionCookieName: pulumi.decodeInput(
        map['sessionCookieName'],
        pulumi.decodeString,
      ),
      sessionTimeout: pulumi.decodeInput(
        map['sessionTimeout'],
        pulumi.decodeInt,
      ),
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
