// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_model_monitoring_objective_config_response.dart';

/// ModelDeploymentMonitoringObjectiveConfig contains the pair of deployed_model_id to ModelMonitoringObjectiveConfig.
class const GoogleCloudAiplatformV1beta1ModelDeploymentMonitoringObjectiveConfigResponse({
  /// The DeployedModel ID of the objective config.
  required final pulumi.Input<String> deployedModelId,

  /// The objective config of for the modelmonitoring job of this deployed model.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigResponse
  >
  objectiveConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployedModelId': deployedModelId,
      'objectiveConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigResponse,
            Map<String, dynamic>
          >(objectiveConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployedModelId: pulumi.decodeInput(
        map['deployedModelId'],
        pulumi.decodeString,
      ),
      objectiveConfig: pulumi.decodeObjectInput(
        map['objectiveConfig'],
        GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigResponse
            .fromMap,
      ),
    );
  }
}
