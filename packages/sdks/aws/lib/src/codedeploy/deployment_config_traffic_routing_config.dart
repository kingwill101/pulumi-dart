// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_config_traffic_routing_config_time_based_canary.dart';
import 'deployment_config_traffic_routing_config_time_based_linear.dart';

class const DeploymentConfigTrafficRoutingConfig({
  /// The time based canary configuration information. If `type` is `TimeBasedLinear`, use `timeBasedLinear` instead.
  final pulumi.Input<DeploymentConfigTrafficRoutingConfigTimeBasedCanary?>?
  timeBasedCanary,

  /// The time based linear configuration information. If `type` is `TimeBasedCanary`, use `timeBasedCanary` instead.
  final pulumi.Input<DeploymentConfigTrafficRoutingConfigTimeBasedLinear?>?
  timeBasedLinear,

  /// Type of traffic routing config. One of `TimeBasedCanary`, `TimeBasedLinear`, `AllAtOnce`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'timeBasedCanary':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentConfigTrafficRoutingConfigTimeBasedCanary,
            Map<String, dynamic>
          >(timeBasedCanary, (value) => value.toMap()),
      'timeBasedLinear':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentConfigTrafficRoutingConfigTimeBasedLinear,
            Map<String, dynamic>
          >(timeBasedLinear, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      timeBasedCanary: pulumi.decodeOptionalObjectInput(
        map['timeBasedCanary'],
        DeploymentConfigTrafficRoutingConfigTimeBasedCanary.fromMap,
      ),
      timeBasedLinear: pulumi.decodeOptionalObjectInput(
        map['timeBasedLinear'],
        DeploymentConfigTrafficRoutingConfigTimeBasedLinear.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
