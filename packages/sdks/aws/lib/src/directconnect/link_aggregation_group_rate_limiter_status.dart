// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LinkAggregationGroupRateLimiterStatus({
  /// Number of rate limiters currently in use.
  final pulumi.Input<int?>? inUse,

  /// Maximum number of rate limiters allowed on the LAG.
  final pulumi.Input<int?>? maxAllowed,

  /// Number of rate limiters remaining (available).
  final pulumi.Input<int?>? remaining,

  /// Total bandwidth allocated across all rate limiters.
  final pulumi.Input<String?>? totalBandwidth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inUse': ?inUse,
      'maxAllowed': ?maxAllowed,
      'remaining': ?remaining,
      'totalBandwidth': ?totalBandwidth,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inUse: pulumi.decodeOptionalInput(map['inUse'], pulumi.decodeInt),
      maxAllowed: pulumi.decodeOptionalInput(
        map['maxAllowed'],
        pulumi.decodeInt,
      ),
      remaining: pulumi.decodeOptionalInput(map['remaining'], pulumi.decodeInt),
      totalBandwidth: pulumi.decodeOptionalInput(
        map['totalBandwidth'],
        pulumi.decodeString,
      ),
    );
  }
}
