// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_pipeline_serial_pipeline_stage_strategy_canary_custom_canary_deployment_phase_config_analysis_google_cloud_alert_policy_check.dart';

class const DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfigAnalysisGoogleCloud({
  /// Optional. A list of Cloud Monitoring Alert Policy checks to perform as part of the analysis.
  final pulumi.Input<
    List<
      DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfigAnalysisGoogleCloudAlertPolicyCheck
    >?
  >?
  alertPolicyChecks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertPolicyChecks':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfigAnalysisGoogleCloudAlertPolicyCheck
            >,
            List<Map<String, dynamic>>
          >(
            alertPolicyChecks,
            (value) =>
                pulumi.Input.encodeList<
                  DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfigAnalysisGoogleCloudAlertPolicyCheck,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertPolicyChecks: pulumi.decodeOptionalInput(
        map['alertPolicyChecks'],
        (value) => pulumi.decodeObjectList(
          value,
          DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfigAnalysisGoogleCloudAlertPolicyCheck
              .fromMap,
        ),
      ),
    );
  }
}
