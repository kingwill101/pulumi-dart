// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConnectionRateLimiterStatus({
  /// Number of rate limiters currently in use.
  required final pulumi.Input<int> inUse,

  /// Maximum number of rate limiters allowed on the connection.
  required final pulumi.Input<int> maxAllowed,

  /// Number of rate limiters remaining (available).
  required final pulumi.Input<int> remaining,

  /// Total bandwidth allocated across all rate limiters.
  required final pulumi.Input<String> totalBandwidth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inUse': inUse,
      'maxAllowed': maxAllowed,
      'remaining': remaining,
      'totalBandwidth': totalBandwidth,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inUse: pulumi.decodeInput(map['inUse'], pulumi.decodeInt),
      maxAllowed: pulumi.decodeInput(map['maxAllowed'], pulumi.decodeInt),
      remaining: pulumi.decodeInput(map['remaining'], pulumi.decodeInt),
      totalBandwidth: pulumi.decodeInput(
        map['totalBandwidth'],
        pulumi.decodeString,
      ),
    );
  }
}
