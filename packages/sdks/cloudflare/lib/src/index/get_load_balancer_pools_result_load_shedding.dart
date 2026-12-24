// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancerPoolsResultLoadShedding({
  /// The percent of traffic to shed from the pool, according to the default policy. Applies to new sessions and traffic without session affinity.
  required final pulumi.Input<double> defaultPercent,

  /// The default policy to use when load shedding. A random policy randomly sheds a given percent of requests. A hash policy computes a hash over the CF-Connecting-IP address and sheds all requests originating from a percent of IPs.
  /// Available values: "random", "hash".
  required final pulumi.Input<String> defaultPolicy,

  /// The percent of existing sessions to shed from the pool, according to the session policy.
  required final pulumi.Input<double> sessionPercent,

  /// Only the hash policy is supported for existing sessions (to avoid exponential decay).
  /// Available values: "hash".
  required final pulumi.Input<String> sessionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultPercent': defaultPercent,
      'defaultPolicy': defaultPolicy,
      'sessionPercent': sessionPercent,
      'sessionPolicy': sessionPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultPercent: pulumi.decodeInput(
        map['defaultPercent'],
        pulumi.decodeNumber,
      ),
      defaultPolicy: pulumi.decodeInput(
        map['defaultPolicy'],
        pulumi.decodeString,
      ),
      sessionPercent: pulumi.decodeInput(
        map['sessionPercent'],
        pulumi.decodeNumber,
      ),
      sessionPolicy: pulumi.decodeInput(
        map['sessionPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
