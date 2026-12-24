// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'traffic_percent_strategy.dart';

/// {@template pulumi_servicemanagement_v1_rollout_args_doc}
/// The set of arguments for Rollout.
/// {@endtemplate}
/// {@macro pulumi_servicemanagement_v1_rollout_args_doc}
class const RolloutArgs({
  /// Creation time of the rollout. Readonly.
  final pulumi.Input<String?>? createTime,

  /// The user who created the Rollout. Readonly.
  final pulumi.Input<String?>? createdBy,

  /// The strategy associated with a rollout to delete a `ManagedService`. Readonly.
  final pulumi.Input<Map<String, dynamic>?>? deleteServiceStrategy,

  /// Optional. Unique identifier of this Rollout. Must be no longer than 63 characters and only lower case letters, digits, '.', '_' and '-' are allowed. If not specified by client, the server will generate one. The generated id will have the form of , where "date" is the create date in ISO 8601 format. "revision number" is a monotonically increasing positive number that is reset every day for each service. An example of the generated rollout_id is '2016-02-16r1'
  final pulumi.Input<String?>? rolloutId,

  /// The name of the service associated with this Rollout.
  required final pulumi.Input<String> serviceName,

  /// Google Service Control selects service configurations based on traffic percentage.
  final pulumi.Input<TrafficPercentStrategy?>? trafficPercentStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'createdBy': ?createdBy,
      'deleteServiceStrategy': ?deleteServiceStrategy,
      'rolloutId': ?rolloutId,
      'serviceName': serviceName,
      'trafficPercentStrategy':
          ?pulumi.Input.mapOptionalInputValue<
            TrafficPercentStrategy,
            Map<String, dynamic>
          >(trafficPercentStrategy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeOptionalInput(
        map['createdBy'],
        pulumi.decodeString,
      ),
      deleteServiceStrategy: pulumi.decodeOptionalInput(
        map['deleteServiceStrategy'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      rolloutId: pulumi.decodeOptionalInput(
        map['rolloutId'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      trafficPercentStrategy: pulumi.decodeOptionalObjectInput(
        map['trafficPercentStrategy'],
        TrafficPercentStrategy.fromMap,
      ),
    );
  }
}
