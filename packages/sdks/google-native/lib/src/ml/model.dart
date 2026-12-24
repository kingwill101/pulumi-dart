import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_ml_v1_version_response.dart';
import 'model_args.dart';

/// Creates a model which will later contain one or more versions. You must add at least one version before you can request predictions from the model. Add versions by calling projects.models.versions.create.
class Model extends pulumi.CustomResource {
  /// The default version of the model. This version will be used to handle prediction requests that do not specify a version. You can change the default version by calling projects.models.versions.setDefault.
  late final pulumi.Output<GoogleCloudMlV1VersionResponse> defaultVersion;

  /// Optional. The description specified for the model when it was created.
  late final pulumi.Output<String> description;

  /// `etag` is used for optimistic concurrency control as a way to help prevent simultaneous updates of a model from overwriting each other. It is strongly suggested that systems make use of the `etag` in the read-modify-write cycle to perform model updates in order to avoid race conditions: An `etag` is returned in the response to `GetModel`, and systems are expected to put that etag in the request to `UpdateModel` to ensure that their change will be applied to the model as intended.
  late final pulumi.Output<String> etag;

  /// Optional. One or more labels that you can add, to organize your models. Each label is a key-value pair, where both the key and the value are arbitrary strings that you supply. For more information, see the documentation on using labels. Note that this field is not updatable for mls1* models.
  late final pulumi.Output<Map<String, String>> labels;

  /// The name specified for the model when it was created. The model name must be unique within the project it is created in.
  late final pulumi.Output<String> name;

  /// Optional. If true, online prediction nodes send `stderr` and `stdout` streams to Cloud Logging. These can be more verbose than the standard access logs (see `onlinePredictionLogging`) and can incur higher cost. However, they are helpful for debugging. Note that [logs may incur a cost](/stackdriver/pricing), especially if your project receives prediction requests at a high QPS. Estimate your costs before enabling this option. Default is false.
  late final pulumi.Output<bool> onlinePredictionConsoleLogging;

  /// Optional. If true, online prediction access logs are sent to Cloud Logging. These logs are like standard server access logs, containing information like timestamp and latency for each request. Note that [logs may incur a cost](/stackdriver/pricing), especially if your project receives prediction requests at a high queries per second rate (QPS). Estimate your costs before enabling this option. Default is false.
  late final pulumi.Output<bool> onlinePredictionLogging;
  late final pulumi.Output<String> project;

  /// Optional. The list of regions where the model is going to be deployed. Only one region per model is supported. Defaults to 'us-central1' if nothing is set. See the available regions for AI Platform services. Note: * No matter where a model is deployed, it can always be accessed by users from anywhere, both for online and batch prediction. * The region for a batch prediction job is set by the region field when submitting the batch prediction job and does not take its value from this field.
  late final pulumi.Output<List<String>> regions;

  /// Creates a new [Model].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Model]. {@macro pulumi_ml_v1_model_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Model(String name, {ModelArgs? args, pulumi.CustomResourceOptions? options})
    : super(
        'google-native:ml/v1:Model',
        name,
        pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
        pulumi.CustomResourceOptions(
          version: '0.32.0',
          replaceOnChanges: ['project'],
        ).merge(options),
      ) {
    defaultVersion = registerOutput<GoogleCloudMlV1VersionResponse>(
      'defaultVersion',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        GoogleCloudMlV1VersionResponse.fromMap,
      ),
    );
    description = registerOutput<String>('description');
    etag = registerOutput<String>('etag');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    this.name = registerOutput<String>('name');
    onlinePredictionConsoleLogging = registerOutput<bool>(
      'onlinePredictionConsoleLogging',
    );
    onlinePredictionLogging = registerOutput<bool>('onlinePredictionLogging');
    project = registerOutput<String>('project');
    regions = registerOutput<List<String>>(
      'regions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }

  /// Creates a typed reference to an existing [Model] resource.
  Model.reference(String urn)
    : super(
        'google-native:ml/v1:Model',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    defaultVersion = registerOutput<GoogleCloudMlV1VersionResponse>(
      'defaultVersion',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        GoogleCloudMlV1VersionResponse.fromMap,
      ),
    );
    description = registerOutput<String>('description');
    etag = registerOutput<String>('etag');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    name = registerOutput<String>('name');
    onlinePredictionConsoleLogging = registerOutput<bool>(
      'onlinePredictionConsoleLogging',
    );
    onlinePredictionLogging = registerOutput<bool>('onlinePredictionLogging');
    project = registerOutput<String>('project');
    regions = registerOutput<List<String>>(
      'regions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
