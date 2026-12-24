// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UsagePlanApiStageThrottle({
  /// API request burst limit, the maximum rate limit over a time ranging from one to a few seconds, depending upon whether the underlying token bucket is at its full capacity.
  final pulumi.Input<int?>? burstLimit,

  /// Method to apply the throttle settings for. Specify the path and method, for example `/test/GET`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> path,

  /// API request steady-state rate limit.
  final pulumi.Input<double?>? rateLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'burstLimit': ?burstLimit,
      'path': path,
      'rateLimit': ?rateLimit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      burstLimit: pulumi.decodeOptionalInput(
        map['burstLimit'],
        pulumi.decodeInt,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      rateLimit: pulumi.decodeOptionalInput(
        map['rateLimit'],
        pulumi.decodeNumber,
      ),
    );
  }
}
