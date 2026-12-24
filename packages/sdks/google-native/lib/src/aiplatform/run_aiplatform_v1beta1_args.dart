// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_aiplatform_v1beta1_run_aiplatform_v1beta1_args_doc}
/// The set of arguments for Run.
/// {@endtemplate}
/// {@macro pulumi_aiplatform_v1beta1_run_aiplatform_v1beta1_args_doc}
class const RunAiplatformV1beta1Args({
  /// Description of this TensorboardRun.
  final pulumi.Input<String?>? description,

  /// User provided name of this TensorboardRun. This value must be unique among all TensorboardRuns belonging to the same parent TensorboardExperiment.
  required final pulumi.Input<String> displayName,

  /// Used to perform a consistent read-modify-write updates. If not set, a blind "overwrite" update happens.
  final pulumi.Input<String?>? etag,
  required final pulumi.Input<String> experimentId,

  /// The labels with user-defined metadata to organize your TensorboardRuns. This field will be used to filter and visualize Runs in the Tensorboard UI. For example, a Vertex AI training job can set a label aiplatform.googleapis.com/training_job_id=xxxxx to all the runs created within that job. An end user can set a label experiment_id=xxxxx for all the runs produced in a Jupyter notebook. These runs can be grouped by a label value and visualized together in the Tensorboard UI. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. No more than 64 user labels can be associated with one TensorboardRun (System labels are excluded). See https://goo.gl/xmQnxf for more information and examples of labels. System reserved label keys are prefixed with "aiplatform.googleapis.com/" and are immutable.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> tensorboardId,

  /// Required. The ID to use for the Tensorboard run, which becomes the final component of the Tensorboard run's resource name. This value should be 1-128 characters, and valid characters are `/a-z-/`.
  required final pulumi.Input<String> tensorboardRunId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': displayName,
      'etag': ?etag,
      'experimentId': experimentId,
      'labels': ?labels,
      'location': ?location,
      'project': ?project,
      'tensorboardId': tensorboardId,
      'tensorboardRunId': tensorboardRunId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      experimentId: pulumi.decodeInput(
        map['experimentId'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tensorboardId: pulumi.decodeInput(
        map['tensorboardId'],
        pulumi.decodeString,
      ),
      tensorboardRunId: pulumi.decodeInput(
        map['tensorboardRunId'],
        pulumi.decodeString,
      ),
    );
  }
}
