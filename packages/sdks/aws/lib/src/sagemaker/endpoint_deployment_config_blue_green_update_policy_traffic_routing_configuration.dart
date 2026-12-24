// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_deployment_config_blue_green_update_policy_traffic_routing_configuration_canary_size.dart';
import 'endpoint_deployment_config_blue_green_update_policy_traffic_routing_configuration_linear_step_size.dart';

class const EndpointDeploymentConfigBlueGreenUpdatePolicyTrafficRoutingConfiguration({
  /// Batch size for the first step to turn on traffic on the new endpoint fleet. Value must be less than or equal to 50% of the variant's total instance count. See Canary Size.
  final pulumi.Input<
    EndpointDeploymentConfigBlueGreenUpdatePolicyTrafficRoutingConfigurationCanarySize?
  >?
  canarySize,

  /// Batch size for each step to turn on traffic on the new endpoint fleet. Value must be 10-50% of the variant's total instance count. See Linear Step Size.
  final pulumi.Input<
    EndpointDeploymentConfigBlueGreenUpdatePolicyTrafficRoutingConfigurationLinearStepSize?
  >?
  linearStepSize,

  /// Traffic routing strategy type. Valid values are: `ALL_AT_ONCE`, `CANARY`, and `LINEAR`.
  required final pulumi.Input<String> type,

  /// The waiting time (in seconds) between incremental steps to turn on traffic on the new endpoint fleet. Valid values are between `0` and `3600`.
  required final pulumi.Input<int> waitIntervalInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canarySize':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointDeploymentConfigBlueGreenUpdatePolicyTrafficRoutingConfigurationCanarySize,
            Map<String, dynamic>
          >(canarySize, (value) => value.toMap()),
      'linearStepSize':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointDeploymentConfigBlueGreenUpdatePolicyTrafficRoutingConfigurationLinearStepSize,
            Map<String, dynamic>
          >(linearStepSize, (value) => value.toMap()),
      'type': type,
      'waitIntervalInSeconds': waitIntervalInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canarySize: pulumi.decodeOptionalObjectInput(
        map['canarySize'],
        EndpointDeploymentConfigBlueGreenUpdatePolicyTrafficRoutingConfigurationCanarySize
            .fromMap,
      ),
      linearStepSize: pulumi.decodeOptionalObjectInput(
        map['linearStepSize'],
        EndpointDeploymentConfigBlueGreenUpdatePolicyTrafficRoutingConfigurationLinearStepSize
            .fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      waitIntervalInSeconds: pulumi.decodeInput(
        map['waitIntervalInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
