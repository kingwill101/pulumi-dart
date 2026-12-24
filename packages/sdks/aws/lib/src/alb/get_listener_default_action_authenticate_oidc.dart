// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetListenerDefaultActionAuthenticateOidc({
  required final pulumi.Input<Map<String, String>>
  authenticationRequestExtraParams,
  required final pulumi.Input<String> authorizationEndpoint,
  required final pulumi.Input<String> clientId,
  required final pulumi.Input<String> clientSecret,
  required final pulumi.Input<String> issuer,
  required final pulumi.Input<String> onUnauthenticatedRequest,
  required final pulumi.Input<String> scope,
  required final pulumi.Input<String> sessionCookieName,
  required final pulumi.Input<int> sessionTimeout,
  required final pulumi.Input<String> tokenEndpoint,
  required final pulumi.Input<String> userInfoEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationRequestExtraParams': authenticationRequestExtraParams,
      'authorizationEndpoint': authorizationEndpoint,
      'clientId': clientId,
      'clientSecret': clientSecret,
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
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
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
