// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancersLoadBalancerServiceHttp({
  required final pulumi.Input<List<String>> certificates,
  required final pulumi.Input<int> cookieLifetime,
  required final pulumi.Input<String> cookieName,
  required final pulumi.Input<bool> redirectHttp,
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
