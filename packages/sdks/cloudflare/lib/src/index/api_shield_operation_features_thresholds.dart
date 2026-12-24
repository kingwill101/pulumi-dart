// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApiShieldOperationFeaturesThresholds({
  /// The total number of auth-ids seen across this calculation.
  final pulumi.Input<int?>? authIdTokens,

  /// The number of data points used for the threshold suggestion calculation.
  final pulumi.Input<int?>? dataPoints,
  final pulumi.Input<String?>? lastUpdated,

  /// The p50 quantile of requests (in period_seconds).
  final pulumi.Input<int?>? p50,

  /// The p90 quantile of requests (in period_seconds).
  final pulumi.Input<int?>? p90,

  /// The p99 quantile of requests (in period_seconds).
  final pulumi.Input<int?>? p99,

  /// The period over which this threshold is suggested.
  final pulumi.Input<int?>? periodSeconds,

  /// The estimated number of requests covered by these calculations.
  final pulumi.Input<int?>? requests,

  /// The suggested threshold in requests done by the same auth*id or period*seconds.
  final pulumi.Input<int?>? suggestedThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authIdTokens': ?authIdTokens,
      'dataPoints': ?dataPoints,
      'lastUpdated': ?lastUpdated,
      'p50': ?p50,
      'p90': ?p90,
      'p99': ?p99,
      'periodSeconds': ?periodSeconds,
      'requests': ?requests,
      'suggestedThreshold': ?suggestedThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authIdTokens: pulumi.decodeOptionalInput(
        map['authIdTokens'],
        pulumi.decodeInt,
      ),
      dataPoints: pulumi.decodeOptionalInput(
        map['dataPoints'],
        pulumi.decodeInt,
      ),
      lastUpdated: pulumi.decodeOptionalInput(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      p50: pulumi.decodeOptionalInput(map['p50'], pulumi.decodeInt),
      p90: pulumi.decodeOptionalInput(map['p90'], pulumi.decodeInt),
      p99: pulumi.decodeOptionalInput(map['p99'], pulumi.decodeInt),
      periodSeconds: pulumi.decodeOptionalInput(
        map['periodSeconds'],
        pulumi.decodeInt,
      ),
      requests: pulumi.decodeOptionalInput(map['requests'], pulumi.decodeInt),
      suggestedThreshold: pulumi.decodeOptionalInput(
        map['suggestedThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
