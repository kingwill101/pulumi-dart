// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_config_minimum_healthy_hosts.dart';
import 'deployment_config_traffic_routing_config.dart';
import 'deployment_config_zonal_config.dart';

/// Input properties used for looking up and filtering DeploymentConfig resources.
class const DeploymentConfigState({
  /// The ARN of the deployment config.
  final pulumi.Input<String?>? arn,

  /// The compute platform can be `Server`, `Lambda`, or `ECS`. Default is `Server`.
  final pulumi.Input<String?>? computePlatform,

  /// The AWS Assigned deployment config ID
  final pulumi.Input<String?>? deploymentConfigId,

  /// The name of the deployment config.
  final pulumi.Input<String?>? deploymentConfigName,

  /// A minimumHealthyHosts block. Required for `Server` compute platform. Minimum Healthy Hosts are documented below.
  final pulumi.Input<DeploymentConfigMinimumHealthyHosts?>? minimumHealthyHosts,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A trafficRoutingConfig block. Traffic Routing Config is documented below.
  final pulumi.Input<DeploymentConfigTrafficRoutingConfig?>?
  trafficRoutingConfig,

  /// A zonalConfig block. Zonal Config is documented below.
  final pulumi.Input<DeploymentConfigZonalConfig?>? zonalConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'computePlatform': ?computePlatform,
      'deploymentConfigId': ?deploymentConfigId,
      'deploymentConfigName': ?deploymentConfigName,
      'minimumHealthyHosts':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentConfigMinimumHealthyHosts,
            Map<String, dynamic>
          >(minimumHealthyHosts, (value) => value.toMap()),
      'region': ?region,
      'trafficRoutingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentConfigTrafficRoutingConfig,
            Map<String, dynamic>
          >(trafficRoutingConfig, (value) => value.toMap()),
      'zonalConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentConfigZonalConfig,
            Map<String, dynamic>
          >(zonalConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      computePlatform: pulumi.decodeOptionalInput(
        map['computePlatform'],
        pulumi.decodeString,
      ),
      deploymentConfigId: pulumi.decodeOptionalInput(
        map['deploymentConfigId'],
        pulumi.decodeString,
      ),
      deploymentConfigName: pulumi.decodeOptionalInput(
        map['deploymentConfigName'],
        pulumi.decodeString,
      ),
      minimumHealthyHosts: pulumi.decodeOptionalObjectInput(
        map['minimumHealthyHosts'],
        DeploymentConfigMinimumHealthyHosts.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      trafficRoutingConfig: pulumi.decodeOptionalObjectInput(
        map['trafficRoutingConfig'],
        DeploymentConfigTrafficRoutingConfig.fromMap,
      ),
      zonalConfig: pulumi.decodeOptionalObjectInput(
        map['zonalConfig'],
        DeploymentConfigZonalConfig.fromMap,
      ),
    );
  }
}
