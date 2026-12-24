// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vertex_ai_tensorboard_run_ai_tensorboard_run_args_doc}
/// The set of arguments for AiTensorboardRun.
/// {@endtemplate}
/// {@macro pulumi_vertex_ai_tensorboard_run_ai_tensorboard_run_args_doc}
class const AiTensorboardRunArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description of this TensorboardRun.
  final pulumi.Input<String?>? description,

  /// User provided name of this TensorboardRun.
  /// This value must be unique among all TensorboardRuns
  /// belonging to the same parent TensorboardExperiment.
  required final pulumi.Input<String> displayName,

  /// The Tensorboard Experiment ID.
  required final pulumi.Input<String> experiment,

  /// The labels with user-defined metadata to organize your TensorboardRuns.
  /// This field will be used to filter and visualize Runs in the Tensorboard UI.
  /// For example, a Vertex AI training job can set a label
  /// aiplatform.googleapis.com/training_job_id=xxxxx to all the runs created
  /// within that job. An end user can set a label experiment_id=xxxxx for all
  /// the runs produced in a Jupyter notebook. These runs can be grouped by a
  /// label value and visualized together in the Tensorboard UI.
  /// Label keys and values can be no longer than 64 characters
  /// (Unicode codepoints), can only contain lowercase letters, numeric
  /// characters, underscores and dashes. International characters are allowed.
  /// No more than 64 user labels can be associated with one TensorboardRun
  /// (System labels are excluded).
  /// See https://goo.gl/xmQnxf for more information and examples of labels.
  /// System reserved label keys are prefixed with "aiplatform.googleapis.com/"
  /// and are immutable.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location of the Tensorboard Run. eg us-central1
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The Tensorboard instance.
  required final pulumi.Input<String> tensorboard,

  /// The ID to use for the Tensorboard run, which becomes the final
  /// component of the Tensorboard run's resource name.
  /// This value should be 1-128 characters, and valid characters
  /// are `/a-z-/`.
  required final pulumi.Input<String> tensorboardRunId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': displayName,
      'experiment': experiment,
      'labels': ?labels,
      'location': location,
      'project': ?project,
      'tensorboard': tensorboard,
      'tensorboardRunId': tensorboardRunId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      experiment: pulumi.decodeInput(map['experiment'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tensorboard: pulumi.decodeInput(map['tensorboard'], pulumi.decodeString),
      tensorboardRunId: pulumi.decodeInput(
        map['tensorboardRunId'],
        pulumi.decodeString,
      ),
    );
  }
}
