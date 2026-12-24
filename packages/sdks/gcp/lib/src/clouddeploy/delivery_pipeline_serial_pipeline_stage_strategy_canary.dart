// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_pipeline_serial_pipeline_stage_strategy_canary_canary_deployment.dart';
import 'delivery_pipeline_serial_pipeline_stage_strategy_canary_custom_canary_deployment.dart';
import 'delivery_pipeline_serial_pipeline_stage_strategy_canary_runtime_config.dart';

class const DeliveryPipelineSerialPipelineStageStrategyCanary({
  /// Configures the progressive based deployment for a Target.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeployment?
  >?
  canaryDeployment,

  /// Configures the progressive based deployment for a Target, but allows customizing at the phase level where a phase represents each of the percentage deployments.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeployment?
  >?
  customCanaryDeployment,

  /// Optional. Runtime specific configurations for the deployment strategy. The runtime configuration is used to determine how Cloud Deploy will split traffic to enable a progressive deployment.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyCanaryRuntimeConfig?
  >?
  runtimeConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canaryDeployment':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeployment,
            Map<String, dynamic>
          >(canaryDeployment, (value) => value.toMap()),
      'customCanaryDeployment':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeployment,
            Map<String, dynamic>
          >(customCanaryDeployment, (value) => value.toMap()),
      'runtimeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyCanaryRuntimeConfig,
            Map<String, dynamic>
          >(runtimeConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canaryDeployment: pulumi.decodeOptionalObjectInput(
        map['canaryDeployment'],
        DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeployment
            .fromMap,
      ),
      customCanaryDeployment: pulumi.decodeOptionalObjectInput(
        map['customCanaryDeployment'],
        DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeployment
            .fromMap,
      ),
      runtimeConfig: pulumi.decodeOptionalObjectInput(
        map['runtimeConfig'],
        DeliveryPipelineSerialPipelineStageStrategyCanaryRuntimeConfig.fromMap,
      ),
    );
  }
}
