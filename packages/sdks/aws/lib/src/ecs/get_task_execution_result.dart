// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_task_execution_capacity_provider_strategy.dart';
import 'get_task_execution_network_configuration.dart';
import 'get_task_execution_overrides.dart';
import 'get_task_execution_placement_constraint.dart';
import 'get_task_execution_placement_strategy.dart';

/// Result data returned by getTaskExecution.
class const GetTaskExecutionResult({
  final List<GetTaskExecutionCapacityProviderStrategy>?
  capacityProviderStrategies,
  final String? clientToken,
  final String? cluster,
  final int? desiredCount,
  final bool? enableEcsManagedTags,
  final bool? enableExecuteCommand,
  final String? group,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? launchType,
  final GetTaskExecutionNetworkConfiguration? networkConfiguration,
  final GetTaskExecutionOverrides? overrides,
  final List<GetTaskExecutionPlacementConstraint>? placementConstraints,
  final List<GetTaskExecutionPlacementStrategy>? placementStrategies,
  final String? platformVersion,
  final String? propagateTags,
  final String? referenceId,
  final String? region,
  final String? startedBy,
  final Map<String, String>? tags,

  /// List of the provisioned task ARNs.
  final List<String>? taskArns,
  final String? taskDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityProviderStrategies': ?switch (capacityProviderStrategies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTaskExecutionCapacityProviderStrategy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'clientToken': ?clientToken,
      'cluster': ?cluster,
      'desiredCount': ?desiredCount,
      'enableEcsManagedTags': ?enableEcsManagedTags,
      'enableExecuteCommand': ?enableExecuteCommand,
      'group': ?group,
      'id': ?id,
      'launchType': ?launchType,
      'networkConfiguration': ?networkConfiguration?.toMap(),
      'overrides': ?overrides?.toMap(),
      'placementConstraints': ?switch (placementConstraints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTaskExecutionPlacementConstraint,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'placementStrategies': ?switch (placementStrategies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTaskExecutionPlacementStrategy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'platformVersion': ?platformVersion,
      'propagateTags': ?propagateTags,
      'referenceId': ?referenceId,
      'region': ?region,
      'startedBy': ?startedBy,
      'tags': ?tags,
      'taskArns': ?taskArns,
      'taskDefinition': ?taskDefinition,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityProviderStrategies: pulumi.decodeOptional(
        map['capacityProviderStrategies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTaskExecutionCapacityProviderStrategy.fromMap,
        ),
      ),
      clientToken: pulumi.decodeOptional(
        map['clientToken'],
        pulumi.decodeString,
      ),
      cluster: pulumi.decodeOptional(map['cluster'], pulumi.decodeString),
      desiredCount: pulumi.decodeOptional(
        map['desiredCount'],
        pulumi.decodeInt,
      ),
      enableEcsManagedTags: pulumi.decodeOptional(
        map['enableEcsManagedTags'],
        pulumi.decodeBool,
      ),
      enableExecuteCommand: pulumi.decodeOptional(
        map['enableExecuteCommand'],
        pulumi.decodeBool,
      ),
      group: pulumi.decodeOptional(map['group'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      launchType: pulumi.decodeOptional(map['launchType'], pulumi.decodeString),
      networkConfiguration: pulumi.decodeNullableObject(
        map['networkConfiguration'],
        GetTaskExecutionNetworkConfiguration.fromMap,
      ),
      overrides: pulumi.decodeNullableObject(
        map['overrides'],
        GetTaskExecutionOverrides.fromMap,
      ),
      placementConstraints: pulumi.decodeOptional(
        map['placementConstraints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTaskExecutionPlacementConstraint.fromMap,
        ),
      ),
      placementStrategies: pulumi.decodeOptional(
        map['placementStrategies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTaskExecutionPlacementStrategy.fromMap,
        ),
      ),
      platformVersion: pulumi.decodeOptional(
        map['platformVersion'],
        pulumi.decodeString,
      ),
      propagateTags: pulumi.decodeOptional(
        map['propagateTags'],
        pulumi.decodeString,
      ),
      referenceId: pulumi.decodeOptional(
        map['referenceId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      startedBy: pulumi.decodeOptional(map['startedBy'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      taskArns: pulumi.decodeOptional(
        map['taskArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      taskDefinition: pulumi.decodeOptional(
        map['taskDefinition'],
        pulumi.decodeString,
      ),
    );
  }
}
