// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_pipeline_serial_pipeline_stage_strategy_canary.dart';
import 'delivery_pipeline_serial_pipeline_stage_strategy_standard.dart';

class const DeliveryPipelineSerialPipelineStageStrategy({
  /// Canary deployment strategy provides progressive percentage based deployments to a Target.
  final pulumi.Input<DeliveryPipelineSerialPipelineStageStrategyCanary?>?
  canary,

  /// Standard deployment strategy executes a single deploy and allows verifying the deployment.
  final pulumi.Input<DeliveryPipelineSerialPipelineStageStrategyStandard?>?
  standard,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canary':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyCanary,
            Map<String, dynamic>
          >(canary, (value) => value.toMap()),
      'standard':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyStandard,
            Map<String, dynamic>
          >(standard, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canary: pulumi.decodeOptionalObjectInput(
        map['canary'],
        DeliveryPipelineSerialPipelineStageStrategyCanary.fromMap,
      ),
      standard: pulumi.decodeOptionalObjectInput(
        map['standard'],
        DeliveryPipelineSerialPipelineStageStrategyStandard.fromMap,
      ),
    );
  }
}
