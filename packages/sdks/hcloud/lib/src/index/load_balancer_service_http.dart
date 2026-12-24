// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerServiceHttp({
  /// List of IDs from certificates which the Load Balancer has.
  final pulumi.Input<List<int>?>? certificates,

  /// Lifetime of the cookie for sticky session (in seconds). Default: `300`
  final pulumi.Input<int?>? cookieLifetime,

  /// Name of the cookie for sticky session. Default: `HCLBSTICKY`
  final pulumi.Input<String?>? cookieName,

  /// Redirect HTTP to HTTPS traffic. Only supported for services with `protocol` `https` using the default HTTP port `80`.
  final pulumi.Input<bool?>? redirectHttp,

  /// Enable sticky sessions
  final pulumi.Input<bool?>? stickySessions,

  /// Idle timeout for HTTP connections in seconds. Must be between `30` and `300`.
  final pulumi.Input<int?>? timeoutIdle,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificates': ?certificates,
      'cookieLifetime': ?cookieLifetime,
      'cookieName': ?cookieName,
      'redirectHttp': ?redirectHttp,
      'stickySessions': ?stickySessions,
      'timeoutIdle': ?timeoutIdle,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificates: pulumi.decodeOptionalInput(
        map['certificates'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      cookieLifetime: pulumi.decodeOptionalInput(
        map['cookieLifetime'],
        pulumi.decodeInt,
      ),
      cookieName: pulumi.decodeOptionalInput(
        map['cookieName'],
        pulumi.decodeString,
      ),
      redirectHttp: pulumi.decodeOptionalInput(
        map['redirectHttp'],
        pulumi.decodeBool,
      ),
      stickySessions: pulumi.decodeOptionalInput(
        map['stickySessions'],
        pulumi.decodeBool,
      ),
      timeoutIdle: pulumi.decodeOptionalInput(
        map['timeoutIdle'],
        pulumi.decodeInt,
      ),
    );
  }
}
