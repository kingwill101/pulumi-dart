// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'daemon_deployment_configuration.dart';
import 'daemon_timeouts.dart';

/// Input properties used for looking up and filtering Daemon resources.
class const DaemonState({
  /// ARN of the daemon.
  final pulumi.Input<String?>? arn,

  /// Set of capacity provider ARNs to use for the daemon.
  final pulumi.Input<List<String>?>? capacityProviderArns,

  /// ARN of the ECS cluster where the daemon will run.
  final pulumi.Input<String?>? clusterArn,

  /// ARN of the daemon task definition to use for the daemon. Drift is not detected on this attribute because the API may report a stale revision while a deployment is in progress.
  final pulumi.Input<String?>? daemonTaskDefinitionArn,

  /// ARN of the most recent daemon deployment.
  final pulumi.Input<String?>? deploymentArn,

  /// Configuration for daemon deployments. See Deployment Configuration below.
  final pulumi.Input<DaemonDeploymentConfiguration?>? deploymentConfiguration,

  /// Whether to enable Amazon ECS managed tags for the tasks within the daemon.
  final pulumi.Input<bool?>? enableEcsManagedTags,

  /// Whether to enable Amazon ECS Exec for the tasks within the daemon.
  final pulumi.Input<bool?>? enableExecuteCommand,

  /// Name of the daemon.
  final pulumi.Input<String?>? name,

  /// Whether to propagate tags from the daemon to tasks. Valid values are `DAEMON` or `NONE`.
  final pulumi.Input<String?>? propagateTags,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of the daemon. Valid values are `ACTIVE` or `DELETE_IN_PROGRESS`.
  final pulumi.Input<String?>? status,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<DaemonTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'capacityProviderArns': ?capacityProviderArns,
      'clusterArn': ?clusterArn,
      'daemonTaskDefinitionArn': ?daemonTaskDefinitionArn,
      'deploymentArn': ?deploymentArn,
      'deploymentConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DaemonDeploymentConfiguration,
            Map<String, dynamic>
          >(deploymentConfiguration, (value) => value.toMap()),
      'enableEcsManagedTags': ?enableEcsManagedTags,
      'enableExecuteCommand': ?enableExecuteCommand,
      'name': ?name,
      'propagateTags': ?propagateTags,
      'region': ?region,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DaemonTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      capacityProviderArns: pulumi.decodeOptionalInput(
        map['capacityProviderArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clusterArn: pulumi.decodeOptionalInput(
        map['clusterArn'],
        pulumi.decodeString,
      ),
      daemonTaskDefinitionArn: pulumi.decodeOptionalInput(
        map['daemonTaskDefinitionArn'],
        pulumi.decodeString,
      ),
      deploymentArn: pulumi.decodeOptionalInput(
        map['deploymentArn'],
        pulumi.decodeString,
      ),
      deploymentConfiguration: pulumi.decodeOptionalObjectInput(
        map['deploymentConfiguration'],
        DaemonDeploymentConfiguration.fromMap,
      ),
      enableEcsManagedTags: pulumi.decodeOptionalInput(
        map['enableEcsManagedTags'],
        pulumi.decodeBool,
      ),
      enableExecuteCommand: pulumi.decodeOptionalInput(
        map['enableExecuteCommand'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      propagateTags: pulumi.decodeOptionalInput(
        map['propagateTags'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        DaemonTimeouts.fromMap,
      ),
    );
  }
}
