// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListenerRuleActionAuthenticateCognito({
  /// The query parameters to include in the redirect request to the authorization endpoint. Max: 10.
  final pulumi.Input<Map<String, String>?>? authenticationRequestExtraParams,

  /// The behavior if the user is not authenticated. Valid values: `deny`, `allow` and `authenticate`
  final pulumi.Input<String?>? onUnauthenticatedRequest,

  /// The set of user claims to be requested from the IdP.
  final pulumi.Input<String?>? scope,

  /// The name of the cookie used to maintain session information.
  final pulumi.Input<String?>? sessionCookieName,

  /// The maximum duration of the authentication session, in seconds.
  final pulumi.Input<int?>? sessionTimeout,

  /// The ARN of the Cognito user pool.
  required final pulumi.Input<String> userPoolArn,

  /// The ID of the Cognito user pool client.
  required final pulumi.Input<String> userPoolClientId,

  /// The domain prefix or fully-qualified domain name of the Cognito user pool.
  required final pulumi.Input<String> userPoolDomain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationRequestExtraParams': ?authenticationRequestExtraParams,
      'onUnauthenticatedRequest': ?onUnauthenticatedRequest,
      'scope': ?scope,
      'sessionCookieName': ?sessionCookieName,
      'sessionTimeout': ?sessionTimeout,
      'userPoolArn': userPoolArn,
      'userPoolClientId': userPoolClientId,
      'userPoolDomain': userPoolDomain,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationRequestExtraParams: pulumi.decodeOptionalInput(
        map['authenticationRequestExtraParams'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      onUnauthenticatedRequest: pulumi.decodeOptionalInput(
        map['onUnauthenticatedRequest'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      sessionCookieName: pulumi.decodeOptionalInput(
        map['sessionCookieName'],
        pulumi.decodeString,
      ),
      sessionTimeout: pulumi.decodeOptionalInput(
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
