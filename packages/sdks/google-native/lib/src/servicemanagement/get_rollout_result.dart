// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'traffic_percent_strategy_response.dart';

/// Result data returned by getRollout.
class const GetRolloutResult({
  /// Creation time of the rollout. Readonly.
  final String? createTime,

  /// The user who created the Rollout. Readonly.
  final String? createdBy,

  /// The strategy associated with a rollout to delete a `ManagedService`. Readonly.
  final Map<String, dynamic>? deleteServiceStrategy,

  /// Optional. Unique identifier of this Rollout. Must be no longer than 63 characters and only lower case letters, digits, '.', '_' and '-' are allowed. If not specified by client, the server will generate one. The generated id will have the form of , where "date" is the create date in ISO 8601 format. "revision number" is a monotonically increasing positive number that is reset every day for each service. An example of the generated rollout_id is '2016-02-16r1'
  final String? rolloutId,

  /// The name of the service associated with this Rollout.
  final String? serviceName,

  /// The status of this rollout. Readonly. In case of a failed rollout, the system will automatically rollback to the current Rollout version. Readonly.
  final String? status,

  /// Google Service Control selects service configurations based on traffic percentage.
  final TrafficPercentStrategyResponse? trafficPercentStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'createdBy': ?createdBy,
      'deleteServiceStrategy': ?deleteServiceStrategy,
      'rolloutId': ?rolloutId,
      'serviceName': ?serviceName,
      'status': ?status,
      'trafficPercentStrategy': ?trafficPercentStrategy?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      createdBy: pulumi.decodeOptional(map['createdBy'], pulumi.decodeString),
      deleteServiceStrategy: pulumi.decodeOptional(
        map['deleteServiceStrategy'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      rolloutId: pulumi.decodeOptional(map['rolloutId'], pulumi.decodeString),
      serviceName: pulumi.decodeOptional(
        map['serviceName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      trafficPercentStrategy: pulumi.decodeNullableObject(
        map['trafficPercentStrategy'],
        TrafficPercentStrategyResponse.fromMap,
      ),
    );
  }
}
