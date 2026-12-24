// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'daemon_deployment_configuration.dart';
import 'daemon_timeouts.dart';

/// {@template pulumi_ecs_daemon_daemon_args_doc}
/// The set of arguments for Daemon.
/// {@endtemplate}
/// {@macro pulumi_ecs_daemon_daemon_args_doc}
class const DaemonArgs({
  /// Set of capacity provider ARNs to use for the daemon.
  required final pulumi.Input<List<String>> capacityProviderArns,

  /// ARN of the ECS cluster where the daemon will run.
  final pulumi.Input<String?>? clusterArn,

  /// ARN of the daemon task definition to use for the daemon. Drift is not detected on this attribute because the API may report a stale revision while a deployment is in progress.
  required final pulumi.Input<String> daemonTaskDefinitionArn,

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

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<DaemonTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityProviderArns': capacityProviderArns,
      'clusterArn': ?clusterArn,
      'daemonTaskDefinitionArn': daemonTaskDefinitionArn,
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
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DaemonTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityProviderArns: pulumi.decodeInput(
        map['capacityProviderArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clusterArn: pulumi.decodeOptionalInput(
        map['clusterArn'],
        pulumi.decodeString,
      ),
      daemonTaskDefinitionArn: pulumi.decodeInput(
        map['daemonTaskDefinitionArn'],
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
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        DaemonTimeouts.fromMap,
      ),
    );
  }
}
