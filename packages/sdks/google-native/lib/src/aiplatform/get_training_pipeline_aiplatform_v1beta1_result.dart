// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_encryption_spec_response.dart';
import 'google_cloud_aiplatform_v1beta1_input_data_config_response.dart';
import 'google_cloud_aiplatform_v1beta1_model_response.dart';
import 'google_rpc_status_response_aiplatform_v1beta1.dart';

/// Result data returned by getTrainingPipeline.
class const GetTrainingPipelineAiplatformV1beta1Result({
  /// Time when the TrainingPipeline was created.
  final String? createTime,

  /// The user-defined name of this TrainingPipeline.
  final String? displayName,

  /// Customer-managed encryption key spec for a TrainingPipeline. If set, this TrainingPipeline will be secured by this key. Note: Model trained by this TrainingPipeline is also secured by this key if model_to_upload is not set separately.
  final GoogleCloudAiplatformV1beta1EncryptionSpecResponse? encryptionSpec,

  /// Time when the TrainingPipeline entered any of the following states: `PIPELINE_STATE_SUCCEEDED`, `PIPELINE_STATE_FAILED`, `PIPELINE_STATE_CANCELLED`.
  final String? endTime,

  /// Only populated when the pipeline's state is `PIPELINE_STATE_FAILED` or `PIPELINE_STATE_CANCELLED`.
  final GoogleRpcStatusResponseAiplatformV1beta1? error,

  /// Specifies Vertex AI owned input data that may be used for training the Model. The TrainingPipeline's training_task_definition should make clear whether this config is used and if there are any special requirements on how it should be filled. If nothing about this config is mentioned in the training_task_definition, then it should be assumed that the TrainingPipeline does not depend on this configuration.
  final GoogleCloudAiplatformV1beta1InputDataConfigResponse? inputDataConfig,

  /// The labels with user-defined metadata to organize TrainingPipelines. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. See https://goo.gl/xmQnxf for more information and examples of labels.
  final Map<String, String>? labels,

  /// Optional. The ID to use for the uploaded Model, which will become the final component of the model resource name. This value may be up to 63 characters, and valid characters are `[a-z0-9_-]`. The first character cannot be a number or hyphen.
  final String? modelId,

  /// Describes the Model that may be uploaded (via ModelService.UploadModel) by this TrainingPipeline. The TrainingPipeline's training_task_definition should make clear whether this Model description should be populated, and if there are any special requirements regarding how it should be filled. If nothing is mentioned in the training_task_definition, then it should be assumed that this field should not be filled and the training task either uploads the Model without a need of this information, or that training task does not support uploading a Model as part of the pipeline. When the Pipeline's state becomes `PIPELINE_STATE_SUCCEEDED` and the trained Model had been uploaded into Vertex AI, then the model_to_upload's resource name is populated. The Model is always uploaded into the Project and Location in which this pipeline is.
  final GoogleCloudAiplatformV1beta1ModelResponse? modelToUpload,

  /// Resource name of the TrainingPipeline.
  final String? name,

  /// Optional. When specify this field, the `model_to_upload` will not be uploaded as a new model, instead, it will become a new version of this `parent_model`.
  final String? parentModel,

  /// Time when the TrainingPipeline for the first time entered the `PIPELINE_STATE_RUNNING` state.
  final String? startTime,

  /// The detailed state of the pipeline.
  final String? state,

  /// A Google Cloud Storage path to the YAML file that defines the training task which is responsible for producing the model artifact, and may also include additional auxiliary work. The definition files that can be used here are found in gs://google-cloud-aiplatform/schema/trainingjob/definition/. Note: The URI given on output will be immutable and probably different, including the URI scheme, than the one given on input. The output URI will point to a location where the user only has a read access.
  final String? trainingTaskDefinition,

  /// The training task's parameter(s), as specified in the training_task_definition's `inputs`.
  final dynamic trainingTaskInputs,

  /// The metadata information as specified in the training_task_definition's `metadata`. This metadata is an auxiliary runtime and final information about the training task. While the pipeline is running this information is populated only at a best effort basis. Only present if the pipeline's training_task_definition contains `metadata` object.
  final dynamic trainingTaskMetadata,

  /// Time when the TrainingPipeline was most recently updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'displayName': ?displayName,
      'encryptionSpec': ?encryptionSpec?.toMap(),
      'endTime': ?endTime,
      'error': ?error?.toMap(),
      'inputDataConfig': ?inputDataConfig?.toMap(),
      'labels': ?labels,
      'modelId': ?modelId,
      'modelToUpload': ?modelToUpload?.toMap(),
      'name': ?name,
      'parentModel': ?parentModel,
      'startTime': ?startTime,
      'state': ?state,
      'trainingTaskDefinition': ?trainingTaskDefinition,
      'trainingTaskInputs': ?trainingTaskInputs,
      'trainingTaskMetadata': ?trainingTaskMetadata,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      encryptionSpec: pulumi.decodeNullableObject(
        map['encryptionSpec'],
        GoogleCloudAiplatformV1beta1EncryptionSpecResponse.fromMap,
      ),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      error: pulumi.decodeNullableObject(
        map['error'],
        GoogleRpcStatusResponseAiplatformV1beta1.fromMap,
      ),
      inputDataConfig: pulumi.decodeNullableObject(
        map['inputDataConfig'],
        GoogleCloudAiplatformV1beta1InputDataConfigResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      modelId: pulumi.decodeOptional(map['modelId'], pulumi.decodeString),
      modelToUpload: pulumi.decodeNullableObject(
        map['modelToUpload'],
        GoogleCloudAiplatformV1beta1ModelResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parentModel: pulumi.decodeOptional(
        map['parentModel'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      trainingTaskDefinition: pulumi.decodeOptional(
        map['trainingTaskDefinition'],
        pulumi.decodeString,
      ),
      trainingTaskInputs: pulumi.decodeOptional(
        map['trainingTaskInputs'],
        (value) => value,
      ),
      trainingTaskMetadata: pulumi.decodeOptional(
        map['trainingTaskMetadata'],
        (value) => value,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
