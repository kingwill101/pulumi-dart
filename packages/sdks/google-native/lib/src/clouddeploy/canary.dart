// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'canary_deployment.dart';
import 'custom_canary_deployment.dart';
import 'runtime_config.dart';

/// Canary represents the canary deployment strategy.
class const Canary({
  /// Configures the progressive based deployment for a Target.
  final pulumi.Input<CanaryDeployment?>? canaryDeployment,

  /// Configures the progressive based deployment for a Target, but allows customizing at the phase level where a phase represents each of the percentage deployments.
  final pulumi.Input<CustomCanaryDeployment?>? customCanaryDeployment,

  /// Optional. Runtime specific configurations for the deployment strategy. The runtime configuration is used to determine how Cloud Deploy will split traffic to enable a progressive deployment.
  final pulumi.Input<RuntimeConfig?>? runtimeConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canaryDeployment':
          ?pulumi.Input.mapOptionalInputValue<
            CanaryDeployment,
            Map<String, dynamic>
          >(canaryDeployment, (value) => value.toMap()),
      'customCanaryDeployment':
          ?pulumi.Input.mapOptionalInputValue<
            CustomCanaryDeployment,
            Map<String, dynamic>
          >(customCanaryDeployment, (value) => value.toMap()),
      'runtimeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeConfig,
            Map<String, dynamic>
          >(runtimeConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canaryDeployment: pulumi.decodeOptionalObjectInput(
        map['canaryDeployment'],
        CanaryDeployment.fromMap,
      ),
      customCanaryDeployment: pulumi.decodeOptionalObjectInput(
        map['customCanaryDeployment'],
        CustomCanaryDeployment.fromMap,
      ),
      runtimeConfig: pulumi.decodeOptionalObjectInput(
        map['runtimeConfig'],
        RuntimeConfig.fromMap,
      ),
    );
  }
}
