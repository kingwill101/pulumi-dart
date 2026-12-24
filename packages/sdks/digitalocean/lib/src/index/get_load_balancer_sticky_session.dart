// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancerStickySession({
  /// the name of the cookie sent to the client
  required final pulumi.Input<String> cookieName,

  /// the number of seconds until the cookie set by the Load Balancer expires
  required final pulumi.Input<int> cookieTtlSeconds,

  /// how and if requests from a client will be persistently served by the same backend droplet
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookieName': cookieName,
      'cookieTtlSeconds': cookieTtlSeconds,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cookieName: pulumi.decodeInput(map['cookieName'], pulumi.decodeString),
      cookieTtlSeconds: pulumi.decodeInput(
        map['cookieTtlSeconds'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
