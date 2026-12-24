// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_pipeline_serial_pipeline_stage_strategy_standard_analysis.dart';
import 'delivery_pipeline_serial_pipeline_stage_strategy_standard_postdeploy.dart';
import 'delivery_pipeline_serial_pipeline_stage_strategy_standard_predeploy.dart';
import 'delivery_pipeline_serial_pipeline_stage_strategy_standard_verify_config.dart';

class const DeliveryPipelineSerialPipelineStageStrategyStandard({
  /// Optional. Configuration for the analysis job.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyStandardAnalysis?
  >?
  analysis,

  /// Optional. Configuration for the postdeploy job. If this is not configured, postdeploy job will not be present.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyStandardPostdeploy?
  >?
  postdeploy,

  /// Optional. Configuration for the predeploy job. If this is not configured, predeploy job will not be present.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyStandardPredeploy?
  >?
  predeploy,

  /// Whether to verify a deployment.
  final pulumi.Input<bool?>? verify,

  /// Optional. Configuration for the verify job.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyStandardVerifyConfig?
  >?
  verifyConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysis':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyStandardAnalysis,
            Map<String, dynamic>
          >(analysis, (value) => value.toMap()),
      'postdeploy':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyStandardPostdeploy,
            Map<String, dynamic>
          >(postdeploy, (value) => value.toMap()),
      'predeploy':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyStandardPredeploy,
            Map<String, dynamic>
          >(predeploy, (value) => value.toMap()),
      'verify': ?verify,
      'verifyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyStandardVerifyConfig,
            Map<String, dynamic>
          >(verifyConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysis: pulumi.decodeOptionalObjectInput(
        map['analysis'],
        DeliveryPipelineSerialPipelineStageStrategyStandardAnalysis.fromMap,
      ),
      postdeploy: pulumi.decodeOptionalObjectInput(
        map['postdeploy'],
        DeliveryPipelineSerialPipelineStageStrategyStandardPostdeploy.fromMap,
      ),
      predeploy: pulumi.decodeOptionalObjectInput(
        map['predeploy'],
        DeliveryPipelineSerialPipelineStageStrategyStandardPredeploy.fromMap,
      ),
      verify: pulumi.decodeOptionalInput(map['verify'], pulumi.decodeBool),
      verifyConfig: pulumi.decodeOptionalObjectInput(
        map['verifyConfig'],
        DeliveryPipelineSerialPipelineStageStrategyStandardVerifyConfig.fromMap,
      ),
    );
  }
}
