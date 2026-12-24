// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerStickySessions({
  /// The name to be used for the cookie sent to the client. This attribute is required when using `cookies` for the sticky sessions type.
  final pulumi.Input<String?>? cookieName,

  /// The number of seconds until the cookie set by the Load Balancer expires. This attribute is required when using `cookies` for the sticky sessions type.
  final pulumi.Input<int?>? cookieTtlSeconds,

  /// An attribute indicating how and if requests from a client will be persistently served by the same backend Droplet. The possible values are `cookies` or `none`. If not specified, the default value is `none`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookieName': ?cookieName,
      'cookieTtlSeconds': ?cookieTtlSeconds,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cookieName: pulumi.decodeOptionalInput(
        map['cookieName'],
        pulumi.decodeString,
      ),
      cookieTtlSeconds: pulumi.decodeOptionalInput(
        map['cookieTtlSeconds'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
