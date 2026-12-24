// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UsagePlanThrottleSettings({
  /// API request burst limit, the maximum rate limit over a time ranging from one to a few seconds, depending upon whether the underlying token bucket is at its full capacity.
  final pulumi.Input<int?>? burstLimit,

  /// API request steady-state rate limit.
  final pulumi.Input<double?>? rateLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'burstLimit': ?burstLimit,
      'rateLimit': ?rateLimit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      burstLimit: pulumi.decodeOptionalInput(
        map['burstLimit'],
        pulumi.decodeInt,
      ),
      rateLimit: pulumi.decodeOptionalInput(
        map['rateLimit'],
        pulumi.decodeNumber,
      ),
    );
  }
}
