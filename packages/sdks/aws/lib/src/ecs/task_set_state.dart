// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'task_set_capacity_provider_strategy.dart';
import 'task_set_load_balancer.dart';
import 'task_set_network_configuration.dart';
import 'task_set_scale.dart';
import 'task_set_service_registries.dart';

/// Input properties used for looking up and filtering TaskSet resources.
class const TaskSetState({
  /// ARN that identifies the task set.
  final pulumi.Input<String?>? arn,

  /// Capacity provider strategy to use for the service. Can be one or more. Defined below.
  final pulumi.Input<List<TaskSetCapacityProviderStrategy>?>?
  capacityProviderStrategies,

  /// Short name or ARN of the cluster that hosts the service to create the task set in.
  final pulumi.Input<String?>? cluster,

  /// External ID associated with the task set.
  final pulumi.Input<String?>? externalId,

  /// Whether to allow deleting the task set without waiting for scaling down to 0. You can force a task set to delete even if it's in the process of scaling a resource. Normally, the provider drains all the tasks before deleting the task set. This bypasses that behavior and potentially leaves resources dangling.
  final pulumi.Input<bool?>? forceDelete,

  /// Launch type on which to run your service. Valid values are `EC2`, `FARGATE`, and `EXTERNAL`. Defaults to `EC2`.
  final pulumi.Input<String?>? launchType,

  /// Details on load balancers that are used with a task set. Detailed below.
  final pulumi.Input<List<TaskSetLoadBalancer>?>? loadBalancers,

  /// Network configuration for the service. Required for task definitions that use the `awsvpc` network mode to receive their own Elastic Network Interface, and not supported for other network modes. Detailed below.
  final pulumi.Input<TaskSetNetworkConfiguration?>? networkConfiguration,

  /// Platform version on which to run your service. Only applicable for `launchType` set to `FARGATE`. Defaults to `LATEST`. More information about Fargate platform versions can be found in the [AWS ECS User Guide](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/platform_versions.html).
  final pulumi.Input<String?>? platformVersion,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Floating-point percentage of the desired number of tasks to place and keep running in the task set. Detailed below.
  final pulumi.Input<TaskSetScale?>? scale,

  /// Short name or ARN of the ECS service.
  final pulumi.Input<String?>? service,

  /// Service discovery registries for the service. The maximum number of `serviceRegistries` blocks is `1`. Detailed below.
  final pulumi.Input<TaskSetServiceRegistries?>? serviceRegistries,

  /// Stability status. This indicates whether the task set has reached a steady state.
  final pulumi.Input<String?>? stabilityStatus,

  /// Status of the task set.
  final pulumi.Input<String?>? status,

  /// Map of tags to assign to the file system. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level. If you have set `copyTagsToBackups` to true, and you specify one or more tags, no existing file system tags are copied from the file system to the backup.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Family and revision (`family:revision`) or full ARN of the task definition to run in your service.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? taskDefinition,

  /// ID of the task set.
  final pulumi.Input<String?>? taskSetId,

  /// Whether the provider should wait until the task set has reached `STEADY_STATE`.
  final pulumi.Input<bool?>? waitUntilStable,

  /// Wait timeout for task set to reach `STEADY_STATE`. Valid time units include `ns`, `us` (or `µs`), `ms`, `s`, `m`, and `h`. Default `10m`.
  final pulumi.Input<String?>? waitUntilStableTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'capacityProviderStrategies':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaskSetCapacityProviderStrategy>,
            List<Map<String, dynamic>>
          >(
            capacityProviderStrategies,
            (value) =>
                pulumi.Input.encodeList<
                  TaskSetCapacityProviderStrategy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cluster': ?cluster,
      'externalId': ?externalId,
      'forceDelete': ?forceDelete,
      'launchType': ?launchType,
      'loadBalancers':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaskSetLoadBalancer>,
            List<Map<String, dynamic>>
          >(
            loadBalancers,
            (value) =>
                pulumi.Input.encodeList<
                  TaskSetLoadBalancer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TaskSetNetworkConfiguration,
            Map<String, dynamic>
          >(networkConfiguration, (value) => value.toMap()),
      'platformVersion': ?platformVersion,
      'region': ?region,
      'scale':
          ?pulumi.Input.mapOptionalInputValue<
            TaskSetScale,
            Map<String, dynamic>
          >(scale, (value) => value.toMap()),
      'service': ?service,
      'serviceRegistries':
          ?pulumi.Input.mapOptionalInputValue<
            TaskSetServiceRegistries,
            Map<String, dynamic>
          >(serviceRegistries, (value) => value.toMap()),
      'stabilityStatus': ?stabilityStatus,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'taskDefinition': ?taskDefinition,
      'taskSetId': ?taskSetId,
      'waitUntilStable': ?waitUntilStable,
      'waitUntilStableTimeout': ?waitUntilStableTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      capacityProviderStrategies: pulumi.decodeOptionalInput(
        map['capacityProviderStrategies'],
        (value) => pulumi.decodeObjectList(
          value,
          TaskSetCapacityProviderStrategy.fromMap,
        ),
      ),
      cluster: pulumi.decodeOptionalInput(map['cluster'], pulumi.decodeString),
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      forceDelete: pulumi.decodeOptionalInput(
        map['forceDelete'],
        pulumi.decodeBool,
      ),
      launchType: pulumi.decodeOptionalInput(
        map['launchType'],
        pulumi.decodeString,
      ),
      loadBalancers: pulumi.decodeOptionalInput(
        map['loadBalancers'],
        (value) => pulumi.decodeObjectList(value, TaskSetLoadBalancer.fromMap),
      ),
      networkConfiguration: pulumi.decodeOptionalObjectInput(
        map['networkConfiguration'],
        TaskSetNetworkConfiguration.fromMap,
      ),
      platformVersion: pulumi.decodeOptionalInput(
        map['platformVersion'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scale: pulumi.decodeOptionalObjectInput(
        map['scale'],
        TaskSetScale.fromMap,
      ),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
      serviceRegistries: pulumi.decodeOptionalObjectInput(
        map['serviceRegistries'],
        TaskSetServiceRegistries.fromMap,
      ),
      stabilityStatus: pulumi.decodeOptionalInput(
        map['stabilityStatus'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      taskDefinition: pulumi.decodeOptionalInput(
        map['taskDefinition'],
        pulumi.decodeString,
      ),
      taskSetId: pulumi.decodeOptionalInput(
        map['taskSetId'],
        pulumi.decodeString,
      ),
      waitUntilStable: pulumi.decodeOptionalInput(
        map['waitUntilStable'],
        pulumi.decodeBool,
      ),
      waitUntilStableTimeout: pulumi.decodeOptionalInput(
        map['waitUntilStableTimeout'],
        pulumi.decodeString,
      ),
    );
  }
}
