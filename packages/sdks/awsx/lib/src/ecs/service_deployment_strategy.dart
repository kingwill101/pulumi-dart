// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blue_green_deployment_strategy.dart';
import 'canary_deployment_strategy.dart';
import 'linear_deployment_strategy.dart';
import 'rolling_deployment_strategy.dart';

class const ServiceDeploymentStrategy({
  /// Configuration for shifting all production traffic to the new revision once it is ready.
  final pulumi.Input<BlueGreenDeploymentStrategy?>? blueGreen,

  /// Configuration for testing an initial percentage of production traffic before shifting the rest.
  ///
  /// Default - no canary configuration
  final pulumi.Input<CanaryDeploymentStrategy?>? canary,

  /// Configuration for shifting production traffic in equal increments.
  ///
  /// Default - no linear configuration
  final pulumi.Input<LinearDeploymentStrategy?>? linear,

  /// Configuration for the rolling update strategy. This is the default.
  final pulumi.Input<RollingDeploymentStrategy?>? rolling,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blueGreen':
          ?pulumi.Input.mapOptionalInputValue<
            BlueGreenDeploymentStrategy,
            Map<String, dynamic>
          >(blueGreen, (value) => value.toMap()),
      'canary':
          ?pulumi.Input.mapOptionalInputValue<
            CanaryDeploymentStrategy,
            Map<String, dynamic>
          >(canary, (value) => value.toMap()),
      'linear':
          ?pulumi.Input.mapOptionalInputValue<
            LinearDeploymentStrategy,
            Map<String, dynamic>
          >(linear, (value) => value.toMap()),
      'rolling':
          ?pulumi.Input.mapOptionalInputValue<
            RollingDeploymentStrategy,
            Map<String, dynamic>
          >(rolling, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blueGreen: pulumi.decodeOptionalObjectInput(
        map['blueGreen'],
        BlueGreenDeploymentStrategy.fromMap,
      ),
      canary: pulumi.decodeOptionalObjectInput(
        map['canary'],
        CanaryDeploymentStrategy.fromMap,
      ),
      linear: pulumi.decodeOptionalObjectInput(
        map['linear'],
        LinearDeploymentStrategy.fromMap,
      ),
      rolling: pulumi.decodeOptionalObjectInput(
        map['rolling'],
        RollingDeploymentStrategy.fromMap,
      ),
    );
  }
}
