// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_pipeline_serial_pipeline_stage_strategy_canary_canary_deployment_analysis.dart';
import 'delivery_pipeline_serial_pipeline_stage_strategy_canary_canary_deployment_postdeploy.dart';
import 'delivery_pipeline_serial_pipeline_stage_strategy_canary_canary_deployment_predeploy.dart';
import 'delivery_pipeline_serial_pipeline_stage_strategy_canary_canary_deployment_verify_config.dart';

class const DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeployment({
  /// Optional. Configuration for the analysis job.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentAnalysis?
  >?
  analysis,

  /// Required. The percentage based deployments that will occur as a part of a `Rollout`. List is expected in ascending order and each integer n is 0 &lt;= n &lt; 100.
  required final pulumi.Input<List<int>> percentages,

  /// Optional. Configuration for the postdeploy job of the last phase. If this is not configured, postdeploy job will not be present.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentPostdeploy?
  >?
  postdeploy,

  /// Optional. Configuration for the predeploy job of the first phase. If this is not configured, predeploy job will not be present.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentPredeploy?
  >?
  predeploy,

  /// Whether to run verify tests after each percentage deployment.
  final pulumi.Input<bool?>? verify,

  /// Optional. Configuration for the verify job.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentVerifyConfig?
  >?
  verifyConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysis':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentAnalysis,
            Map<String, dynamic>
          >(analysis, (value) => value.toMap()),
      'percentages': percentages,
      'postdeploy':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentPostdeploy,
            Map<String, dynamic>
          >(postdeploy, (value) => value.toMap()),
      'predeploy':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentPredeploy,
            Map<String, dynamic>
          >(predeploy, (value) => value.toMap()),
      'verify': ?verify,
      'verifyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentVerifyConfig,
            Map<String, dynamic>
          >(verifyConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysis: pulumi.decodeOptionalObjectInput(
        map['analysis'],
        DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentAnalysis
            .fromMap,
      ),
      percentages: pulumi.decodeInput(
        map['percentages'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      postdeploy: pulumi.decodeOptionalObjectInput(
        map['postdeploy'],
        DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentPostdeploy
            .fromMap,
      ),
      predeploy: pulumi.decodeOptionalObjectInput(
        map['predeploy'],
        DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentPredeploy
            .fromMap,
      ),
      verify: pulumi.decodeOptionalInput(map['verify'], pulumi.decodeBool),
      verifyConfig: pulumi.decodeOptionalObjectInput(
        map['verifyConfig'],
        DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentVerifyConfig
            .fromMap,
      ),
    );
  }
}
