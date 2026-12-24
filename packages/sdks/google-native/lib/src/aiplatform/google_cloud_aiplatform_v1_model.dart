// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1_encryption_spec.dart';
import 'google_cloud_aiplatform_v1_explanation_spec.dart';
import 'google_cloud_aiplatform_v1_model_container_spec.dart';
import 'google_cloud_aiplatform_v1_predict_schemata.dart';

/// A trained machine learning Model.
class const GoogleCloudAiplatformV1Model({
  /// Immutable. The path to the directory containing the Model artifact and any of its supporting files. Not present for AutoML Models or Large Models.
  final pulumi.Input<String?>? artifactUri,

  /// Input only. The specification of the container that is to be used when deploying this Model. The specification is ingested upon ModelService.UploadModel, and all binaries it contains are copied and stored internally by Vertex AI. Not present for AutoML Models or Large Models.
  final pulumi.Input<GoogleCloudAiplatformV1ModelContainerSpec?>? containerSpec,

  /// The description of the Model.
  final pulumi.Input<String?>? description,

  /// The display name of the Model. The name can be up to 128 characters long and can consist of any UTF-8 characters.
  required final pulumi.Input<String> displayName,

  /// Customer-managed encryption key spec for a Model. If set, this Model and all sub-resources of this Model will be secured by this key.
  final pulumi.Input<GoogleCloudAiplatformV1EncryptionSpec?>? encryptionSpec,

  /// Used to perform consistent read-modify-write updates. If not set, a blind "overwrite" update happens.
  final pulumi.Input<String?>? etag,

  /// The default explanation specification for this Model. The Model can be used for requesting explanation after being deployed if it is populated. The Model can be used for batch explanation if it is populated. All fields of the explanation_spec can be overridden by explanation_spec of DeployModelRequest.deployed_model, or explanation_spec of BatchPredictionJob. If the default explanation specification is not set for this Model, this Model can still be used for requesting explanation by setting explanation_spec of DeployModelRequest.deployed_model and for batch explanation by setting explanation_spec of BatchPredictionJob.
  final pulumi.Input<GoogleCloudAiplatformV1ExplanationSpec?>? explanationSpec,

  /// The labels with user-defined metadata to organize your Models. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. See https://goo.gl/xmQnxf for more information and examples of labels.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Immutable. An additional information about the Model; the schema of the metadata can be found in metadata_schema. Unset if the Model does not have any additional information.
  final pulumi.Input<dynamic>? metadata,

  /// Immutable. Points to a YAML file stored on Google Cloud Storage describing additional information about the Model, that is specific to it. Unset if the Model does not have any additional information. The schema is defined as an OpenAPI 3.0.2 [Schema Object](https://github.com/OAI/OpenAPI-Specification/blob/main/versions/3.0.2.md#schemaObject). AutoML Models always have this field populated by Vertex AI, if no additional metadata is needed, this field is set to an empty string. Note: The URI given on output will be immutable and probably different, including the URI scheme, than the one given on input. The output URI will point to a location where the user only has a read access.
  final pulumi.Input<String?>? metadataSchemaUri,

  /// The resource name of the Model.
  final pulumi.Input<String?>? name,

  /// Optional. This field is populated if the model is produced by a pipeline job.
  final pulumi.Input<String?>? pipelineJob,

  /// The schemata that describe formats of the Model's predictions and explanations as given and returned via PredictionService.Predict and PredictionService.Explain.
  final pulumi.Input<GoogleCloudAiplatformV1PredictSchemata?>? predictSchemata,

  /// User provided version aliases so that a model version can be referenced via alias (i.e. `projects/{project}/locations/{location}/models/{model_id}@{version_alias}` instead of auto-generated version id (i.e. `projects/{project}/locations/{location}/models/{model_id}@{version_id})`. The format is a-z{0,126}[a-z0-9] to distinguish from version_id. A default version alias will be created for the first version of the model, and there must be exactly one default version alias for a model.
  final pulumi.Input<List<String>?>? versionAliases,

  /// The description of this version.
  final pulumi.Input<String?>? versionDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactUri': ?artifactUri,
      'containerSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1ModelContainerSpec,
            Map<String, dynamic>
          >(containerSpec, (value) => value.toMap()),
      'description': ?description,
      'displayName': displayName,
      'encryptionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1EncryptionSpec,
            Map<String, dynamic>
          >(encryptionSpec, (value) => value.toMap()),
      'etag': ?etag,
      'explanationSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1ExplanationSpec,
            Map<String, dynamic>
          >(explanationSpec, (value) => value.toMap()),
      'labels': ?labels,
      'metadata': ?metadata,
      'metadataSchemaUri': ?metadataSchemaUri,
      'name': ?name,
      'pipelineJob': ?pipelineJob,
      'predictSchemata':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1PredictSchemata,
            Map<String, dynamic>
          >(predictSchemata, (value) => value.toMap()),
      'versionAliases': ?versionAliases,
      'versionDescription': ?versionDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactUri: pulumi.decodeOptionalInput(
        map['artifactUri'],
        pulumi.decodeString,
      ),
      containerSpec: pulumi.decodeOptionalObjectInput(
        map['containerSpec'],
        GoogleCloudAiplatformV1ModelContainerSpec.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      encryptionSpec: pulumi.decodeOptionalObjectInput(
        map['encryptionSpec'],
        GoogleCloudAiplatformV1EncryptionSpec.fromMap,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      explanationSpec: pulumi.decodeOptionalObjectInput(
        map['explanationSpec'],
        GoogleCloudAiplatformV1ExplanationSpec.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      metadataSchemaUri: pulumi.decodeOptionalInput(
        map['metadataSchemaUri'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pipelineJob: pulumi.decodeOptionalInput(
        map['pipelineJob'],
        pulumi.decodeString,
      ),
      predictSchemata: pulumi.decodeOptionalObjectInput(
        map['predictSchemata'],
        GoogleCloudAiplatformV1PredictSchemata.fromMap,
      ),
      versionAliases: pulumi.decodeOptionalInput(
        map['versionAliases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      versionDescription: pulumi.decodeOptionalInput(
        map['versionDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
