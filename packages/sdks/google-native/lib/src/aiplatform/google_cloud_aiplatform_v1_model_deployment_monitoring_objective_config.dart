// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1_model_monitoring_objective_config.dart';

/// ModelDeploymentMonitoringObjectiveConfig contains the pair of deployed_model_id to ModelMonitoringObjectiveConfig.
class const GoogleCloudAiplatformV1ModelDeploymentMonitoringObjectiveConfig({
  /// The DeployedModel ID of the objective config.
  final pulumi.Input<String?>? deployedModelId,

  /// The objective config of for the modelmonitoring job of this deployed model.
  final pulumi.Input<GoogleCloudAiplatformV1ModelMonitoringObjectiveConfig?>?
  objectiveConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployedModelId': ?deployedModelId,
      'objectiveConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1ModelMonitoringObjectiveConfig,
            Map<String, dynamic>
          >(objectiveConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployedModelId: pulumi.decodeOptionalInput(
        map['deployedModelId'],
        pulumi.decodeString,
      ),
      objectiveConfig: pulumi.decodeOptionalObjectInput(
        map['objectiveConfig'],
        GoogleCloudAiplatformV1ModelMonitoringObjectiveConfig.fromMap,
      ),
    );
  }
}
