// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetListenerDefaultActionAuthenticateCognito({
  required final pulumi.Input<Map<String, String>>
  authenticationRequestExtraParams,
  required final pulumi.Input<String> onUnauthenticatedRequest,
  required final pulumi.Input<String> scope,
  required final pulumi.Input<String> sessionCookieName,
  required final pulumi.Input<int> sessionTimeout,
  required final pulumi.Input<String> userPoolArn,
  required final pulumi.Input<String> userPoolClientId,
  required final pulumi.Input<String> userPoolDomain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationRequestExtraParams': authenticationRequestExtraParams,
      'onUnauthenticatedRequest': onUnauthenticatedRequest,
      'scope': scope,
      'sessionCookieName': sessionCookieName,
      'sessionTimeout': sessionTimeout,
      'userPoolArn': userPoolArn,
      'userPoolClientId': userPoolClientId,
      'userPoolDomain': userPoolDomain,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationRequestExtraParams: pulumi.decodeInput(
        map['authenticationRequestExtraParams'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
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
      userPoolArn: pulumi.decodeInput(map['userPoolArn'], pulumi.decodeString),
      userPoolClientId: pulumi.decodeInput(
        map['userPoolClientId'],
        pulumi.decodeString,
      ),
      userPoolDomain: pulumi.decodeInput(
        map['userPoolDomain'],
        pulumi.decodeString,
      ),
    );
  }
}
