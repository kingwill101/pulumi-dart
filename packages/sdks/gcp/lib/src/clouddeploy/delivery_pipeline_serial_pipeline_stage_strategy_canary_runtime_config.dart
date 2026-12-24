// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_pipeline_serial_pipeline_stage_strategy_canary_runtime_config_cloud_run.dart';
import 'delivery_pipeline_serial_pipeline_stage_strategy_canary_runtime_config_kubernetes.dart';

class const DeliveryPipelineSerialPipelineStageStrategyCanaryRuntimeConfig({
  /// Cloud Run runtime configuration.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyCanaryRuntimeConfigCloudRun?
  >?
  cloudRun,

  /// Kubernetes runtime configuration.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyCanaryRuntimeConfigKubernetes?
  >?
  kubernetes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudRun':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyCanaryRuntimeConfigCloudRun,
            Map<String, dynamic>
          >(cloudRun, (value) => value.toMap()),
      'kubernetes':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyCanaryRuntimeConfigKubernetes,
            Map<String, dynamic>
          >(kubernetes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudRun: pulumi.decodeOptionalObjectInput(
        map['cloudRun'],
        DeliveryPipelineSerialPipelineStageStrategyCanaryRuntimeConfigCloudRun
            .fromMap,
      ),
      kubernetes: pulumi.decodeOptionalObjectInput(
        map['kubernetes'],
        DeliveryPipelineSerialPipelineStageStrategyCanaryRuntimeConfigKubernetes
            .fromMap,
      ),
    );
  }
}
