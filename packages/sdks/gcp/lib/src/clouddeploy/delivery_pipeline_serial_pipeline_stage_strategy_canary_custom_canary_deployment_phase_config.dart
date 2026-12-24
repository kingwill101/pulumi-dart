// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_pipeline_serial_pipeline_stage_strategy_canary_custom_canary_deployment_phase_config_analysis.dart';
import 'delivery_pipeline_serial_pipeline_stage_strategy_canary_custom_canary_deployment_phase_config_postdeploy.dart';
import 'delivery_pipeline_serial_pipeline_stage_strategy_canary_custom_canary_deployment_phase_config_predeploy.dart';
import 'delivery_pipeline_serial_pipeline_stage_strategy_canary_custom_canary_deployment_phase_config_verify_config.dart';

class const DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfig({
  /// Optional. Configuration for the analysis job.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfigAnalysis?
  >?
  analysis,

  /// Required. Percentage deployment for the phase.
  required final pulumi.Input<int> percentage,

  /// Required. The ID to assign to the `Rollout` phase. This value must consist of lower-case letters, numbers, and hyphens, start with a letter and end with a letter or a number, and have a max length of 63 characters. In other words, it must match the following regex: `^a-z?$`.
  required final pulumi.Input<String> phaseId,

  /// Optional. Configuration for the postdeploy job of this phase. If this is not configured, postdeploy job will not be present for this phase.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfigPostdeploy?
  >?
  postdeploy,

  /// Optional. Configuration for the predeploy job of this phase. If this is not configured, predeploy job will not be present for this phase.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfigPredeploy?
  >?
  predeploy,

  /// Skaffold profiles to use when rendering the manifest for this phase. These are in addition to the profiles list specified in the `DeliveryPipeline` stage.
  final pulumi.Input<List<String>?>? profiles,

  /// Whether to run verify tests after the deployment.
  final pulumi.Input<bool?>? verify,

  /// Optional. Configuration for the verify job.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfigVerifyConfig?
  >?
  verifyConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysis':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfigAnalysis,
            Map<String, dynamic>
          >(analysis, (value) => value.toMap()),
      'percentage': percentage,
      'phaseId': phaseId,
      'postdeploy':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfigPostdeploy,
            Map<String, dynamic>
          >(postdeploy, (value) => value.toMap()),
      'predeploy':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfigPredeploy,
            Map<String, dynamic>
          >(predeploy, (value) => value.toMap()),
      'profiles': ?profiles,
      'verify': ?verify,
      'verifyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfigVerifyConfig,
            Map<String, dynamic>
          >(verifyConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysis: pulumi.decodeOptionalObjectInput(
        map['analysis'],
        DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfigAnalysis
            .fromMap,
      ),
      percentage: pulumi.decodeInput(map['percentage'], pulumi.decodeInt),
      phaseId: pulumi.decodeInput(map['phaseId'], pulumi.decodeString),
      postdeploy: pulumi.decodeOptionalObjectInput(
        map['postdeploy'],
        DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfigPostdeploy
            .fromMap,
      ),
      predeploy: pulumi.decodeOptionalObjectInput(
        map['predeploy'],
        DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfigPredeploy
            .fromMap,
      ),
      profiles: pulumi.decodeOptionalInput(
        map['profiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      verify: pulumi.decodeOptionalInput(map['verify'], pulumi.decodeBool),
      verifyConfig: pulumi.decodeOptionalObjectInput(
        map['verifyConfig'],
        DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfigVerifyConfig
            .fromMap,
      ),
    );
  }
}
