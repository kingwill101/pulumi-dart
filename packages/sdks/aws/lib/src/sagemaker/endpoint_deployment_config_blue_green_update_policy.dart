// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_deployment_config_blue_green_update_policy_traffic_routing_configuration.dart';

class const EndpointDeploymentConfigBlueGreenUpdatePolicy({
  final pulumi.Input<int?>? maximumExecutionTimeoutInSeconds,

  /// Additional waiting time in seconds after the completion of an endpoint deployment before terminating the old endpoint fleet. Default is `0`. Valid values are between `0` and `3600`.
  final pulumi.Input<int?>? terminationWaitInSeconds,

  /// Defines the traffic routing strategy to shift traffic from the old fleet to the new fleet during an endpoint deployment. See Traffic Routing Configuration.
  required final pulumi.Input<
    EndpointDeploymentConfigBlueGreenUpdatePolicyTrafficRoutingConfiguration
  >
  trafficRoutingConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maximumExecutionTimeoutInSeconds': ?maximumExecutionTimeoutInSeconds,
      'terminationWaitInSeconds': ?terminationWaitInSeconds,
      'trafficRoutingConfiguration':
          pulumi.Input.mapInputValue<
            EndpointDeploymentConfigBlueGreenUpdatePolicyTrafficRoutingConfiguration,
            Map<String, dynamic>
          >(trafficRoutingConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximumExecutionTimeoutInSeconds: pulumi.decodeOptionalInput(
        map['maximumExecutionTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
      terminationWaitInSeconds: pulumi.decodeOptionalInput(
        map['terminationWaitInSeconds'],
        pulumi.decodeInt,
      ),
      trafficRoutingConfiguration: pulumi.decodeObjectInput(
        map['trafficRoutingConfiguration'],
        EndpointDeploymentConfigBlueGreenUpdatePolicyTrafficRoutingConfiguration
            .fromMap,
      ),
    );
  }
}
