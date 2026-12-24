// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_model_development_cluster_runtime_training_service.dart';
import 'ai_model_development_cluster_runtime_xmanager.dart';

class const AiModelDevelopmentClusterRuntime({
  /// (Output)
  /// The training services running on this Vertex AI Training Cluster.
  /// Structure is documented below.
  final pulumi.Input<List<AiModelDevelopmentClusterRuntimeTrainingService>?>?
  trainingServices,

  /// (Output)
  /// A purpose-built, output-only view of the XManager instance attached to a
  /// cluster.
  /// Structure is documented below.
  final pulumi.Input<List<AiModelDevelopmentClusterRuntimeXmanager>?>?
  xmanagers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'trainingServices':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiModelDevelopmentClusterRuntimeTrainingService>,
            List<Map<String, dynamic>>
          >(
            trainingServices,
            (value) =>
                pulumi.Input.encodeList<
                  AiModelDevelopmentClusterRuntimeTrainingService,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'xmanagers':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiModelDevelopmentClusterRuntimeXmanager>,
            List<Map<String, dynamic>>
          >(
            xmanagers,
            (value) =>
                pulumi.Input.encodeList<
                  AiModelDevelopmentClusterRuntimeXmanager,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      trainingServices: pulumi.decodeOptionalInput(
        map['trainingServices'],
        (value) => pulumi.decodeObjectList(
          value,
          AiModelDevelopmentClusterRuntimeTrainingService.fromMap,
        ),
      ),
      xmanagers: pulumi.decodeOptionalInput(
        map['xmanagers'],
        (value) => pulumi.decodeObjectList(
          value,
          AiModelDevelopmentClusterRuntimeXmanager.fromMap,
        ),
      ),
    );
  }
}
