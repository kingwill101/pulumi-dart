// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional details for quota exceeded error for resource quota.
class const QuotaExceededInfoResponseComputeBeta({
  /// The map holding related quota dimensions.
  required final pulumi.Input<Map<String, String>> dimensions,

  /// Future quota limit being rolled out. The limit's unit depends on the quota type or metric.
  required final pulumi.Input<double> futureLimit,

  /// Current effective quota limit. The limit's unit depends on the quota type or metric.
  required final pulumi.Input<double> limit,

  /// The name of the quota limit.
  required final pulumi.Input<String> limitName,

  /// The Compute Engine quota metric name.
  required final pulumi.Input<String> metricName,

  /// Rollout status of the future quota limit.
  required final pulumi.Input<String> rolloutStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions': dimensions,
      'futureLimit': futureLimit,
      'limit': limit,
      'limitName': limitName,
      'metricName': metricName,
      'rolloutStatus': rolloutStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeInput(
        map['dimensions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      futureLimit: pulumi.decodeInput(map['futureLimit'], pulumi.decodeNumber),
      limit: pulumi.decodeInput(map['limit'], pulumi.decodeNumber),
      limitName: pulumi.decodeInput(map['limitName'], pulumi.decodeString),
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      rolloutStatus: pulumi.decodeInput(
        map['rolloutStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
