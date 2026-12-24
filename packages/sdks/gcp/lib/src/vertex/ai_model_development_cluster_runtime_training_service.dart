// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_model_development_cluster_runtime_training_service_deployment_spec.dart';
import 'ai_model_development_cluster_runtime_training_service_service_status.dart';

class const AiModelDevelopmentClusterRuntimeTrainingService({
  /// (Output)
  /// Time when the TrainingService was created.
  final pulumi.Input<String?>? createTime,

  /// (Output)
  /// Orchestrator-agnostic deployment spec.
  /// Structure is documented below.
  final pulumi.Input<
    List<AiModelDevelopmentClusterRuntimeTrainingServiceDeploymentSpec>?
  >?
  deploymentSpecs,

  /// (Output)
  /// Cloud Storage bucket name dynamically GCSFuse-mounted on all nodes, for
  /// storing checkpoints and other service outputs.
  final pulumi.Input<String?>? gcsBucket,

  /// (Output)
  /// Cloud Storage URI of the squashfs (.sqsh) container image.
  final pulumi.Input<String?>? imageUri,

  /// (Output)
  /// Identifier. Resource name of the TrainingService. Format:
  /// `projects/{project}/locations/{location}/modelDevelopmentClusters/{cluster}/trainingServices/{training_service}`
  final pulumi.Input<String?>? name,

  /// (Output)
  /// Status of a TrainingService.
  /// Structure is documented below.
  final pulumi.Input<
    List<AiModelDevelopmentClusterRuntimeTrainingServiceServiceStatus>?
  >?
  serviceStatuses,

  /// (Output)
  /// Time when the TrainingService was most recently updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deploymentSpecs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiModelDevelopmentClusterRuntimeTrainingServiceDeploymentSpec>,
            List<Map<String, dynamic>>
          >(
            deploymentSpecs,
            (value) =>
                pulumi.Input.encodeList<
                  AiModelDevelopmentClusterRuntimeTrainingServiceDeploymentSpec,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gcsBucket': ?gcsBucket,
      'imageUri': ?imageUri,
      'name': ?name,
      'serviceStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiModelDevelopmentClusterRuntimeTrainingServiceServiceStatus>,
            List<Map<String, dynamic>>
          >(
            serviceStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  AiModelDevelopmentClusterRuntimeTrainingServiceServiceStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deploymentSpecs: pulumi.decodeOptionalInput(
        map['deploymentSpecs'],
        (value) => pulumi.decodeObjectList(
          value,
          AiModelDevelopmentClusterRuntimeTrainingServiceDeploymentSpec.fromMap,
        ),
      ),
      gcsBucket: pulumi.decodeOptionalInput(
        map['gcsBucket'],
        pulumi.decodeString,
      ),
      imageUri: pulumi.decodeOptionalInput(
        map['imageUri'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      serviceStatuses: pulumi.decodeOptionalInput(
        map['serviceStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          AiModelDevelopmentClusterRuntimeTrainingServiceServiceStatus.fromMap,
        ),
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
