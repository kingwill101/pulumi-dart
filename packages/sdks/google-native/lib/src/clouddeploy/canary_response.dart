// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'canary_deployment_response.dart';
import 'custom_canary_deployment_response.dart';
import 'runtime_config_response.dart';

/// Canary represents the canary deployment strategy.
class const CanaryResponse({
  /// Configures the progressive based deployment for a Target.
  required final pulumi.Input<CanaryDeploymentResponse> canaryDeployment,

  /// Configures the progressive based deployment for a Target, but allows customizing at the phase level where a phase represents each of the percentage deployments.
  required final pulumi.Input<CustomCanaryDeploymentResponse>
  customCanaryDeployment,

  /// Optional. Runtime specific configurations for the deployment strategy. The runtime configuration is used to determine how Cloud Deploy will split traffic to enable a progressive deployment.
  required final pulumi.Input<RuntimeConfigResponse> runtimeConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canaryDeployment':
          pulumi.Input.mapInputValue<
            CanaryDeploymentResponse,
            Map<String, dynamic>
          >(canaryDeployment, (value) => value.toMap()),
      'customCanaryDeployment':
          pulumi.Input.mapInputValue<
            CustomCanaryDeploymentResponse,
            Map<String, dynamic>
          >(customCanaryDeployment, (value) => value.toMap()),
      'runtimeConfig':
          pulumi.Input.mapInputValue<
            RuntimeConfigResponse,
            Map<String, dynamic>
          >(runtimeConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canaryDeployment: pulumi.decodeObjectInput(
        map['canaryDeployment'],
        CanaryDeploymentResponse.fromMap,
      ),
      customCanaryDeployment: pulumi.decodeObjectInput(
        map['customCanaryDeployment'],
        CustomCanaryDeploymentResponse.fromMap,
      ),
      runtimeConfig: pulumi.decodeObjectInput(
        map['runtimeConfig'],
        RuntimeConfigResponse.fromMap,
      ),
    );
  }
}
