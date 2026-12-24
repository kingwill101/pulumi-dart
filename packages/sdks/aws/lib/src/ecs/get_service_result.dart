// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_capacity_provider_strategy.dart';
import 'get_service_deployment.dart';
import 'get_service_deployment_configuration.dart';
import 'get_service_deployment_controller.dart';
import 'get_service_event.dart';
import 'get_service_load_balancer.dart';
import 'get_service_network_configuration.dart';
import 'get_service_ordered_placement_strategy.dart';
import 'get_service_placement_constraint.dart';
import 'get_service_service_registry.dart';
import 'get_service_task_set.dart';

/// Result data returned by getService.
class const GetServiceResult({
  /// ARN of the task set
  final String? arn,

  /// Whether Availability Zone rebalancing is enabled
  final String? availabilityZoneRebalancing,

  /// Capacity provider strategy for the service. See `capacityProviderStrategy` Block for details.
  final List<GetServiceCapacityProviderStrategy>? capacityProviderStrategies,
  final String? clusterArn,

  /// Time when task set was created (RFC3339 format)
  final String? createdAt,

  /// Principal that created the service
  final String? createdBy,

  /// Deployment configuration for the service. See `deploymentConfiguration` Block for details.
  final List<GetServiceDeploymentConfiguration>? deploymentConfigurations,

  /// Deployment controller configuration. See `deploymentController` Block for details.
  final List<GetServiceDeploymentController>? deploymentControllers,

  /// Current deployments for the service. See `deployments` Block for details.
  final List<GetServiceDeployment>? deployments,

  /// Desired number of tasks
  final int? desiredCount,

  /// Whether ECS managed tags are enabled
  final bool? enableEcsManagedTags,

  /// Whether execute command functionality is enabled
  final bool? enableExecuteCommand,

  /// Recent service events. See `events` Block for details.
  final List<GetServiceEvent>? events,

  /// Grace period for health checks
  final int? healthCheckGracePeriodSeconds,

  /// ARN of the IAM role associated with the service
  final String? iamRole,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Launch type for the ECS Service
  final String? launchType,

  /// Load balancers for the ECS Service. See `loadBalancer` Block for details.
  final List<GetServiceLoadBalancer>? loadBalancers,

  /// Network configuration for the service. See `networkConfiguration` Block for details.
  final List<GetServiceNetworkConfiguration>? networkConfigurations,

  /// Placement strategy for tasks. See `orderedPlacementStrategy` Block for details.
  final List<GetServiceOrderedPlacementStrategy>? orderedPlacementStrategies,

  /// Number of pending tasks
  final int? pendingCount,

  /// Placement constraints for tasks. See `placementConstraints` Block for details.
  final List<GetServicePlacementConstraint>? placementConstraints,

  /// Platform family for Fargate tasks
  final String? platformFamily,

  /// Platform version for Fargate tasks
  final String? platformVersion,

  /// Whether tags are propagated from task definition or service
  final String? propagateTags,
  final String? region,

  /// Number of running tasks
  final int? runningCount,

  /// Scheduling strategy for the ECS Service
  final String? schedulingStrategy,
  final String? serviceName,

  /// Service discovery registries. See `serviceRegistries` Block for details.
  final List<GetServiceServiceRegistry>? serviceRegistries,

  /// Task set status
  final String? status,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Task definition ARN
  final String? taskDefinition,

  /// Task sets for the service. See `taskSets` Block for details.
  final List<GetServiceTaskSet>? taskSets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilityZoneRebalancing': ?availabilityZoneRebalancing,
      'capacityProviderStrategies': ?switch (capacityProviderStrategies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceCapacityProviderStrategy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'clusterArn': ?clusterArn,
      'createdAt': ?createdAt,
      'createdBy': ?createdBy,
      'deploymentConfigurations': ?switch (deploymentConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceDeploymentConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'deploymentControllers': ?switch (deploymentControllers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceDeploymentController,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'deployments': ?switch (deployments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceDeployment, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'desiredCount': ?desiredCount,
      'enableEcsManagedTags': ?enableEcsManagedTags,
      'enableExecuteCommand': ?enableExecuteCommand,
      'events': ?switch (events) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceEvent, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'healthCheckGracePeriodSeconds': ?healthCheckGracePeriodSeconds,
      'iamRole': ?iamRole,
      'id': ?id,
      'launchType': ?launchType,
      'loadBalancers': ?switch (loadBalancers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceLoadBalancer, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'networkConfigurations': ?switch (networkConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceNetworkConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'orderedPlacementStrategies': ?switch (orderedPlacementStrategies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceOrderedPlacementStrategy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'pendingCount': ?pendingCount,
      'placementConstraints': ?switch (placementConstraints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServicePlacementConstraint,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'platformFamily': ?platformFamily,
      'platformVersion': ?platformVersion,
      'propagateTags': ?propagateTags,
      'region': ?region,
      'runningCount': ?runningCount,
      'schedulingStrategy': ?schedulingStrategy,
      'serviceName': ?serviceName,
      'serviceRegistries': ?switch (serviceRegistries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceServiceRegistry,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'tags': ?tags,
      'taskDefinition': ?taskDefinition,
      'taskSets': ?switch (taskSets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceTaskSet, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      availabilityZoneRebalancing: pulumi.decodeOptional(
        map['availabilityZoneRebalancing'],
        pulumi.decodeString,
      ),
      capacityProviderStrategies: pulumi.decodeOptional(
        map['capacityProviderStrategies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceCapacityProviderStrategy.fromMap,
        ),
      ),
      clusterArn: pulumi.decodeOptional(map['clusterArn'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      createdBy: pulumi.decodeOptional(map['createdBy'], pulumi.decodeString),
      deploymentConfigurations: pulumi.decodeOptional(
        map['deploymentConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceDeploymentConfiguration.fromMap,
        ),
      ),
      deploymentControllers: pulumi.decodeOptional(
        map['deploymentControllers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceDeploymentController.fromMap,
        ),
      ),
      deployments: pulumi.decodeOptional(
        map['deployments'],
        (value) => pulumi.decodeObjectList(value, GetServiceDeployment.fromMap),
      ),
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
      events: pulumi.decodeOptional(
        map['events'],
        (value) => pulumi.decodeObjectList(value, GetServiceEvent.fromMap),
      ),
      healthCheckGracePeriodSeconds: pulumi.decodeOptional(
        map['healthCheckGracePeriodSeconds'],
        pulumi.decodeInt,
      ),
      iamRole: pulumi.decodeOptional(map['iamRole'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      launchType: pulumi.decodeOptional(map['launchType'], pulumi.decodeString),
      loadBalancers: pulumi.decodeOptional(
        map['loadBalancers'],
        (value) =>
            pulumi.decodeObjectList(value, GetServiceLoadBalancer.fromMap),
      ),
      networkConfigurations: pulumi.decodeOptional(
        map['networkConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceNetworkConfiguration.fromMap,
        ),
      ),
      orderedPlacementStrategies: pulumi.decodeOptional(
        map['orderedPlacementStrategies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceOrderedPlacementStrategy.fromMap,
        ),
      ),
      pendingCount: pulumi.decodeOptional(
        map['pendingCount'],
        pulumi.decodeInt,
      ),
      placementConstraints: pulumi.decodeOptional(
        map['placementConstraints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServicePlacementConstraint.fromMap,
        ),
      ),
      platformFamily: pulumi.decodeOptional(
        map['platformFamily'],
        pulumi.decodeString,
      ),
      platformVersion: pulumi.decodeOptional(
        map['platformVersion'],
        pulumi.decodeString,
      ),
      propagateTags: pulumi.decodeOptional(
        map['propagateTags'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      runningCount: pulumi.decodeOptional(
        map['runningCount'],
        pulumi.decodeInt,
      ),
      schedulingStrategy: pulumi.decodeOptional(
        map['schedulingStrategy'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeOptional(
        map['serviceName'],
        pulumi.decodeString,
      ),
      serviceRegistries: pulumi.decodeOptional(
        map['serviceRegistries'],
        (value) =>
            pulumi.decodeObjectList(value, GetServiceServiceRegistry.fromMap),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      taskDefinition: pulumi.decodeOptional(
        map['taskDefinition'],
        pulumi.decodeString,
      ),
      taskSets: pulumi.decodeOptional(
        map['taskSets'],
        (value) => pulumi.decodeObjectList(value, GetServiceTaskSet.fromMap),
      ),
    );
  }
}
