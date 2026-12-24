import 'package:pulumi/pulumi.dart' as pulumi;

import 'run_aiplatform_v1beta1_args.dart';

/// Creates a TensorboardRun.
/// Auto-naming is currently not supported for this resource.
class RunAiplatformV1beta1 extends pulumi.CustomResource {
  /// Timestamp when this TensorboardRun was created.
  late final pulumi.Output<String> createTime;

  /// Description of this TensorboardRun.
  late final pulumi.Output<String> description;

  /// User provided name of this TensorboardRun. This value must be unique among all TensorboardRuns belonging to the same parent TensorboardExperiment.
  late final pulumi.Output<String> displayName;

  /// Used to perform a consistent read-modify-write updates. If not set, a blind "overwrite" update happens.
  late final pulumi.Output<String> etag;
  late final pulumi.Output<String> experimentId;

  /// The labels with user-defined metadata to organize your TensorboardRuns. This field will be used to filter and visualize Runs in the Tensorboard UI. For example, a Vertex AI training job can set a label aiplatform.googleapis.com/training_job_id=xxxxx to all the runs created within that job. An end user can set a label experiment_id=xxxxx for all the runs produced in a Jupyter notebook. These runs can be grouped by a label value and visualized together in the Tensorboard UI. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. No more than 64 user labels can be associated with one TensorboardRun (System labels are excluded). See https://goo.gl/xmQnxf for more information and examples of labels. System reserved label keys are prefixed with "aiplatform.googleapis.com/" and are immutable.
  late final pulumi.Output<Map<String, String>> labels;
  late final pulumi.Output<String> location;

  /// Name of the TensorboardRun. Format: `projects/{project}/locations/{location}/tensorboards/{tensorboard}/experiments/{experiment}/runs/{run}`
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;
  late final pulumi.Output<String> tensorboardId;

  /// Required. The ID to use for the Tensorboard run, which becomes the final component of the Tensorboard run's resource name. This value should be 1-128 characters, and valid characters are `/a-z-/`.
  late final pulumi.Output<String> tensorboardRunId;

  /// Timestamp when this TensorboardRun was last updated.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [RunAiplatformV1beta1].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [RunAiplatformV1beta1]. {@macro pulumi_aiplatform_v1beta1_run_aiplatform_v1beta1_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  RunAiplatformV1beta1(
    String name, {
    RunAiplatformV1beta1Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:aiplatform/v1beta1:Run',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: [
             'experimentId',
             'location',
             'project',
             'tensorboardId',
             'tensorboardRunId',
           ],
         ).merge(options),
       ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    displayName = registerOutput<String>('displayName');
    etag = registerOutput<String>('etag');
    experimentId = registerOutput<String>('experimentId');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    tensorboardId = registerOutput<String>('tensorboardId');
    tensorboardRunId = registerOutput<String>('tensorboardRunId');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [RunAiplatformV1beta1] resource.
  RunAiplatformV1beta1.reference(String urn)
    : super(
        'google-native:aiplatform/v1beta1:Run',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    displayName = registerOutput<String>('displayName');
    etag = registerOutput<String>('etag');
    experimentId = registerOutput<String>('experimentId');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    tensorboardId = registerOutput<String>('tensorboardId');
    tensorboardRunId = registerOutput<String>('tensorboardRunId');
    updateTime = registerOutput<String>('updateTime');
  }
}
