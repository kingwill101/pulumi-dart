// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListenerDefaultActionAuthenticateCognito({
  /// Query parameters to include in the redirect request to the authorization endpoint. Max: 10. See below.
  final pulumi.Input<Map<String, String>?>? authenticationRequestExtraParams,

  /// Behavior if the user is not authenticated. Valid values are `deny`, `allow` and `authenticate`.
  final pulumi.Input<String?>? onUnauthenticatedRequest,

  /// Set of user claims to be requested from the IdP.
  final pulumi.Input<String?>? scope,

  /// Name of the cookie used to maintain session information.
  final pulumi.Input<String?>? sessionCookieName,

  /// Maximum duration of the authentication session, in seconds.
  final pulumi.Input<int?>? sessionTimeout,

  /// ARN of the Cognito user pool.
  required final pulumi.Input<String> userPoolArn,

  /// ID of the Cognito user pool client.
  required final pulumi.Input<String> userPoolClientId,

  /// Domain prefix or fully-qualified domain name of the Cognito user pool.
  ///
  /// The following arguments are optional:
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
