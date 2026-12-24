// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_gateway_service_ingress_path.dart';
import 'express_gateway_service_network_configuration.dart';
import 'express_gateway_service_primary_container.dart';
import 'express_gateway_service_scaling_target.dart';
import 'express_gateway_service_timeouts.dart';

/// Input properties used for looking up and filtering ExpressGatewayService resources.
class const ExpressGatewayServiceState({
  /// Name or ARN of the ECS cluster. Defaults to `default`.
  final pulumi.Input<String?>? cluster,

  /// Number of CPU units used by the task. Valid values are powers of 2 between 256 and 4096. Defaults to `1024`.
  final pulumi.Input<String?>? cpu,

  /// CPU architecture of the tasks. Valid values are `X86_64` and `ARM64`. Defaults to `X86_64`.
  final pulumi.Input<String?>? cpuArchitecture,

  /// (**Deprecated**) ARN of the current deployment.
  final pulumi.Input<String?>? currentDeployment,

  /// ARN of the IAM role that allows ECS to pull container images and publish container logs to Amazon CloudWatch.
  final pulumi.Input<String?>? executionRoleArn,

  /// Path for health check requests. Defaults to `/`.
  final pulumi.Input<String?>? healthCheckPath,

  /// ARN of the IAM role that allows ECS to manage AWS infrastructure on your behalf. **Important:** The infrastructure role cannot be modified after the service is created. Changing this forces a new resource to be created.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? infrastructureRoleArn,

  /// List of ingress paths for the service. See `ingressPaths` Block below.
  final pulumi.Input<List<ExpressGatewayServiceIngressPath>?>? ingressPaths,

  /// Amount of memory (in MiB) used by the task. Valid values are between 512 and 8192. Defaults to `2048`.
  final pulumi.Input<String?>? memory,

  /// Network configuration for the service. See `networkConfiguration` Block below.
  final pulumi.Input<List<ExpressGatewayServiceNetworkConfiguration>?>?
  networkConfigurations,
  final pulumi.Input<ExpressGatewayServicePrimaryContainer?>? primaryContainer,

  /// AWS region where the service will be created. If not specified, the region configured in the provider will be used.
  final pulumi.Input<String?>? region,

  /// Auto-scaling configuration for the service. See `scalingTarget` Block below.
  final pulumi.Input<List<ExpressGatewayServiceScalingTarget>?>? scalingTargets,

  /// ARN of the Express Gateway Service.
  final pulumi.Input<String?>? serviceArn,

  /// Name of the service. If not specified, a name will be generated. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? serviceName,

  /// ARN of the service revision.
  final pulumi.Input<String?>? serviceRevisionArn,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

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
      'currentDeployment': ?currentDeployment,
      'executionRoleArn': ?executionRoleArn,
      'healthCheckPath': ?healthCheckPath,
      'infrastructureRoleArn': ?infrastructureRoleArn,
      'ingressPaths':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExpressGatewayServiceIngressPath>,
            List<Map<String, dynamic>>
          >(
            ingressPaths,
            (value) =>
                pulumi.Input.encodeList<
                  ExpressGatewayServiceIngressPath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
          ?pulumi.Input.mapOptionalInputValue<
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
      'serviceArn': ?serviceArn,
      'serviceName': ?serviceName,
      'serviceRevisionArn': ?serviceRevisionArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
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
      currentDeployment: pulumi.decodeOptionalInput(
        map['currentDeployment'],
        pulumi.decodeString,
      ),
      executionRoleArn: pulumi.decodeOptionalInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      healthCheckPath: pulumi.decodeOptionalInput(
        map['healthCheckPath'],
        pulumi.decodeString,
      ),
      infrastructureRoleArn: pulumi.decodeOptionalInput(
        map['infrastructureRoleArn'],
        pulumi.decodeString,
      ),
      ingressPaths: pulumi.decodeOptionalInput(
        map['ingressPaths'],
        (value) => pulumi.decodeObjectList(
          value,
          ExpressGatewayServiceIngressPath.fromMap,
        ),
      ),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeString),
      networkConfigurations: pulumi.decodeOptionalInput(
        map['networkConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ExpressGatewayServiceNetworkConfiguration.fromMap,
        ),
      ),
      primaryContainer: pulumi.decodeOptionalObjectInput(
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
      serviceArn: pulumi.decodeOptionalInput(
        map['serviceArn'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
      serviceRevisionArn: pulumi.decodeOptionalInput(
        map['serviceRevisionArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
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
