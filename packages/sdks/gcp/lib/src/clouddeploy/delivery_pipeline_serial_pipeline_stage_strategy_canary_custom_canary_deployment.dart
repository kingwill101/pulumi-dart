// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_pipeline_serial_pipeline_stage_strategy_canary_custom_canary_deployment_phase_config.dart';

class const DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeployment({
  /// Required. Configuration for each phase in the canary deployment in the order executed.
  required final pulumi.Input<
    List<
      DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfig
    >
  >
  phaseConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'phaseConfigs':
          pulumi.Input.mapInputValue<
            List<
              DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfig
            >,
            List<Map<String, dynamic>>
          >(
            phaseConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      phaseConfigs: pulumi.decodeInput(
        map['phaseConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfig
              .fromMap,
        ),
      ),
    );
  }
}
