// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_evaluation_config.dart';

/// {@template pulumi_dialogflow_v2_evaluation_args_doc}
/// The set of arguments for Evaluation.
/// {@endtemplate}
/// {@macro pulumi_dialogflow_v2_evaluation_args_doc}
class const EvaluationArgs({
  required final pulumi.Input<String> conversationModelId,

  /// Optional. The display name of the model evaluation. At most 64 bytes long.
  final pulumi.Input<String?>? displayName,

  /// Optional. The configuration of the evaluation task.
  final pulumi.Input<GoogleCloudDialogflowV2EvaluationConfig?>?
  evaluationConfig,
  final pulumi.Input<String?>? location,

  /// The resource name of the evaluation. Format: `projects//conversationModels//evaluations/`
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversationModelId': conversationModelId,
      'displayName': ?displayName,
      'evaluationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2EvaluationConfig,
            Map<String, dynamic>
          >(evaluationConfig, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversationModelId: pulumi.decodeInput(
        map['conversationModelId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      evaluationConfig: pulumi.decodeOptionalObjectInput(
        map['evaluationConfig'],
        GoogleCloudDialogflowV2EvaluationConfig.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
