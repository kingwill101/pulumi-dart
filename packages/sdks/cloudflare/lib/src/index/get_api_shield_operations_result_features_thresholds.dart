// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApiShieldOperationsResultFeaturesThresholds({
  /// The total number of auth-ids seen across this calculation.
  required final pulumi.Input<int> authIdTokens,

  /// The number of data points used for the threshold suggestion calculation.
  required final pulumi.Input<int> dataPoints,
  required final pulumi.Input<String> lastUpdated,

  /// The p50 quantile of requests (in period_seconds).
  required final pulumi.Input<int> p50,

  /// The p90 quantile of requests (in period_seconds).
  required final pulumi.Input<int> p90,

  /// The p99 quantile of requests (in period_seconds).
  required final pulumi.Input<int> p99,

  /// The period over which this threshold is suggested.
  required final pulumi.Input<int> periodSeconds,

  /// The estimated number of requests covered by these calculations.
  required final pulumi.Input<int> requests,

  /// The suggested threshold in requests done by the same auth*id or period*seconds.
  required final pulumi.Input<int> suggestedThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authIdTokens': authIdTokens,
      'dataPoints': dataPoints,
      'lastUpdated': lastUpdated,
      'p50': p50,
      'p90': p90,
      'p99': p99,
      'periodSeconds': periodSeconds,
      'requests': requests,
      'suggestedThreshold': suggestedThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authIdTokens: pulumi.decodeInput(map['authIdTokens'], pulumi.decodeInt),
      dataPoints: pulumi.decodeInput(map['dataPoints'], pulumi.decodeInt),
      lastUpdated: pulumi.decodeInput(map['lastUpdated'], pulumi.decodeString),
      p50: pulumi.decodeInput(map['p50'], pulumi.decodeInt),
      p90: pulumi.decodeInput(map['p90'], pulumi.decodeInt),
      p99: pulumi.decodeInput(map['p99'], pulumi.decodeInt),
      periodSeconds: pulumi.decodeInput(map['periodSeconds'], pulumi.decodeInt),
      requests: pulumi.decodeInput(map['requests'], pulumi.decodeInt),
      suggestedThreshold: pulumi.decodeInput(
        map['suggestedThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
