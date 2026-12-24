// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerPoolLoadShedding({
  /// The percent of traffic to shed from the pool, according to the default policy. Applies to new sessions and traffic without session affinity.
  final pulumi.Input<double?>? defaultPercent,

  /// The default policy to use when load shedding. A random policy randomly sheds a given percent of requests. A hash policy computes a hash over the CF-Connecting-IP address and sheds all requests originating from a percent of IPs.
  /// Available values: "random", "hash".
  final pulumi.Input<String?>? defaultPolicy,

  /// The percent of existing sessions to shed from the pool, according to the session policy.
  final pulumi.Input<double?>? sessionPercent,

  /// Only the hash policy is supported for existing sessions (to avoid exponential decay).
  /// Available values: "hash".
  final pulumi.Input<String?>? sessionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultPercent': ?defaultPercent,
      'defaultPolicy': ?defaultPolicy,
      'sessionPercent': ?sessionPercent,
      'sessionPolicy': ?sessionPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultPercent: pulumi.decodeOptionalInput(
        map['defaultPercent'],
        pulumi.decodeNumber,
      ),
      defaultPolicy: pulumi.decodeOptionalInput(
        map['defaultPolicy'],
        pulumi.decodeString,
      ),
      sessionPercent: pulumi.decodeOptionalInput(
        map['sessionPercent'],
        pulumi.decodeNumber,
      ),
      sessionPolicy: pulumi.decodeOptionalInput(
        map['sessionPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
