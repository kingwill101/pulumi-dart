// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_gateway_service_network_configuration.dart';
import 'express_gateway_service_primary_container.dart';
import 'express_gateway_service_scaling_target.dart';
import 'express_gateway_service_timeouts.dart';

/// {@template pulumi_ecs_express_gateway_service_express_gateway_service_args_doc}
/// The set of arguments for ExpressGatewayService.
/// {@endtemplate}
/// {@macro pulumi_ecs_express_gateway_service_express_gateway_service_args_doc}
class const ExpressGatewayServiceArgs({
  /// Name or ARN of the ECS cluster. Defaults to `default`.
  final pulumi.Input<String?>? cluster,

  /// Number of CPU units used by the task. Valid values are powers of 2 between 256 and 4096. Defaults to `1024`.
  final pulumi.Input<String?>? cpu,

  /// CPU architecture of the tasks. Valid values are `X86_64` and `ARM64`. Defaults to `X86_64`.
  final pulumi.Input<String?>? cpuArchitecture,

  /// ARN of the IAM role that allows ECS to pull container images and publish container logs to Amazon CloudWatch.
  required final pulumi.Input<String> executionRoleArn,

  /// Path for health check requests. Defaults to `/`.
  final pulumi.Input<String?>? healthCheckPath,

  /// ARN of the IAM role that allows ECS to manage AWS infrastructure on your behalf. **Important:** The infrastructure role cannot be modified after the service is created. Changing this forces a new resource to be created.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> infrastructureRoleArn,

  /// Amount of memory (in MiB) used by the task. Valid values are between 512 and 8192. Defaults to `2048`.
  final pulumi.Input<String?>? memory,

  /// Network configuration for the service. See `networkConfiguration` Block below.
  final pulumi.Input<List<ExpressGatewayServiceNetworkConfiguration>?>?
  networkConfigurations,
  required final pulumi.Input<ExpressGatewayServicePrimaryContainer>
  primaryContainer,

  /// AWS region where the service will be created. If not specified, the region configured in the provider will be used.
  final pulumi.Input<String?>? region,

  /// Auto-scaling configuration for the service. See `scalingTarget` Block below.
  final pulumi.Input<List<ExpressGatewayServiceScalingTarget>?>? scalingTargets,

  /// Name of the service. If not specified, a name will be generated. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? serviceName,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ARN of the IAM role that allows your Amazon ECS container task to make calls to other AWS services.
  final pulumi.Input<String?>? taskRoleArn,
  final pulumi.Input<ExpressGatewayServiceTimeouts?>? timeouts,

  /// Whether to wait for the service to reach a steady state before considering the operation complete. Defaults to `false`.
  final pulumi.Input<bool?>? waitForSteadyState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cluster': ?cluster,
      'cpu': ?cpu,
      'cpuArchitecture': ?cpuArchitecture,
      'executionRoleArn': executionRoleArn,
      'healthCheckPath': ?healthCheckPath,
      'infrastructureRoleArn': infrastructureRoleArn,
      'memory': ?memory,
      'networkConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExpressGatewayServiceNetworkConfiguration>,
            List<Map<String, dynamic>>
          >(
            networkConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ExpressGatewayServiceNetworkConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'primaryContainer':
          pulumi.Input.mapInputValue<
            ExpressGatewayServicePrimaryContainer,
            Map<String, dynamic>
          >(primaryContainer, (value) => value.toMap()),
      'region': ?region,
      'scalingTargets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExpressGatewayServiceScalingTarget>,
            List<Map<String, dynamic>>
          >(
            scalingTargets,
            (value) =>
                pulumi.Input.encodeList<
                  ExpressGatewayServiceScalingTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceName': ?serviceName,
      'tags': ?tags,
      'taskRoleArn': ?taskRoleArn,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressGatewayServiceTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'waitForSteadyState': ?waitForSteadyState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cluster: pulumi.decodeOptionalInput(map['cluster'], pulumi.decodeString),
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeString),
      cpuArchitecture: pulumi.decodeOptionalInput(
        map['cpuArchitecture'],
        pulumi.decodeString,
      ),
      executionRoleArn: pulumi.decodeInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      healthCheckPath: pulumi.decodeOptionalInput(
        map['healthCheckPath'],
        pulumi.decodeString,
      ),
      infrastructureRoleArn: pulumi.decodeInput(
        map['infrastructureRoleArn'],
        pulumi.decodeString,
      ),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeString),
      networkConfigurations: pulumi.decodeOptionalInput(
        map['networkConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ExpressGatewayServiceNetworkConfiguration.fromMap,
        ),
      ),
      primaryContainer: pulumi.decodeObjectInput(
        map['primaryContainer'],
        ExpressGatewayServicePrimaryContainer.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scalingTargets: pulumi.decodeOptionalInput(
        map['scalingTargets'],
        (value) => pulumi.decodeObjectList(
          value,
          ExpressGatewayServiceScalingTarget.fromMap,
        ),
      ),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      taskRoleArn: pulumi.decodeOptionalInput(
        map['taskRoleArn'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ExpressGatewayServiceTimeouts.fromMap,
      ),
      waitForSteadyState: pulumi.decodeOptionalInput(
        map['waitForSteadyState'],
        pulumi.decodeBool,
      ),
    );
  }
}
