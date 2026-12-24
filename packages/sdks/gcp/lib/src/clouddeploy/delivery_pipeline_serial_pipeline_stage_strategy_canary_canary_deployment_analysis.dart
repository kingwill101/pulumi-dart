// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_pipeline_serial_pipeline_stage_strategy_canary_canary_deployment_analysis_custom_check.dart';
import 'delivery_pipeline_serial_pipeline_stage_strategy_canary_canary_deployment_analysis_google_cloud.dart';

class const DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentAnalysis({
  /// Optional. Custom analysis checks from 3P metric providers.
  final pulumi.Input<
    List<
      DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentAnalysisCustomCheck
    >?
  >?
  customChecks,

  /// Required. The amount of time in minutes the analysis on the target will last. If all analysis checks have successfully completed before the specified duration, the analysis is successful. If a check is still running while the specified duration passes, it will wait for that check to complete to determine if the analysis is successful. The maximum duration is 48 hours.
  required final pulumi.Input<String> duration,

  /// Optional. Google Cloud - based analysis checks.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentAnalysisGoogleCloud?
  >?
  googleCloud,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customChecks':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentAnalysisCustomCheck
            >,
            List<Map<String, dynamic>>
          >(
            customChecks,
            (value) =>
                pulumi.Input.encodeList<
                  DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentAnalysisCustomCheck,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'duration': duration,
      'googleCloud':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentAnalysisGoogleCloud,
            Map<String, dynamic>
          >(googleCloud, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customChecks: pulumi.decodeOptionalInput(
        map['customChecks'],
        (value) => pulumi.decodeObjectList(
          value,
          DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentAnalysisCustomCheck
              .fromMap,
        ),
      ),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      googleCloud: pulumi.decodeOptionalObjectInput(
        map['googleCloud'],
        DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentAnalysisGoogleCloud
            .fromMap,
      ),
    );
  }
}
