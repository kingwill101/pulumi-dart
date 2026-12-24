// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailQuotaInfo({
  /// (Output)
  /// The map holding related quota dimensions
  final pulumi.Input<Map<String, String>?>? dimensions,

  /// (Output)
  /// Future quota limit being rolled out. The limit's unit depends on the quota type or metric.
  final pulumi.Input<int?>? futureLimit,

  /// (Output)
  /// Current effective quota limit. The limit's unit depends on the quota type or metric.
  final pulumi.Input<int?>? limit,

  /// (Output)
  /// The name of the quota limit.
  final pulumi.Input<String?>? limitName,

  /// (Output)
  /// The Compute Engine quota metric name.
  final pulumi.Input<String?>? metricName,

  /// (Output)
  /// Rollout status of the future quota limit.
  final pulumi.Input<String?>? rolloutStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions': ?dimensions,
      'futureLimit': ?futureLimit,
      'limit': ?limit,
      'limitName': ?limitName,
      'metricName': ?metricName,
      'rolloutStatus': ?rolloutStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      futureLimit: pulumi.decodeOptionalInput(
        map['futureLimit'],
        pulumi.decodeInt,
      ),
      limit: pulumi.decodeOptionalInput(map['limit'], pulumi.decodeInt),
      limitName: pulumi.decodeOptionalInput(
        map['limitName'],
        pulumi.decodeString,
      ),
      metricName: pulumi.decodeOptionalInput(
        map['metricName'],
        pulumi.decodeString,
      ),
      rolloutStatus: pulumi.decodeOptionalInput(
        map['rolloutStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
