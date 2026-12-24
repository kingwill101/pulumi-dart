// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancerServiceHttp({
  /// (list[int]) List of IDs from certificates which the Load Balancer has.
  required final pulumi.Input<List<String>> certificates,

  /// (int) Lifetime of the cookie for sticky session (in seconds).
  required final pulumi.Input<int> cookieLifetime,

  /// (string) Name of the cookie for sticky session.
  required final pulumi.Input<String> cookieName,

  /// (string) Determine if all requests from port 80 should be redirected to port 443.
  required final pulumi.Input<bool> redirectHttp,

  /// (string) Determine if sticky sessions are enabled or not.
  required final pulumi.Input<bool> stickySessions,
  required final pulumi.Input<int> timeoutIdle,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificates': certificates,
      'cookieLifetime': cookieLifetime,
      'cookieName': cookieName,
      'redirectHttp': redirectHttp,
      'stickySessions': stickySessions,
      'timeoutIdle': timeoutIdle,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificates: pulumi.decodeInput(
        map['certificates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cookieLifetime: pulumi.decodeInput(
        map['cookieLifetime'],
        pulumi.decodeInt,
      ),
      cookieName: pulumi.decodeInput(map['cookieName'], pulumi.decodeString),
      redirectHttp: pulumi.decodeInput(map['redirectHttp'], pulumi.decodeBool),
      stickySessions: pulumi.decodeInput(
        map['stickySessions'],
        pulumi.decodeBool,
      ),
      timeoutIdle: pulumi.decodeInput(map['timeoutIdle'], pulumi.decodeInt),
    );
  }
}
