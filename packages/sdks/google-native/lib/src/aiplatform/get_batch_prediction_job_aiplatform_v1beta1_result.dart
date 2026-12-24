// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_batch_dedicated_resources_response.dart';
import 'google_cloud_aiplatform_v1beta1_batch_prediction_job_input_config_response.dart';
import 'google_cloud_aiplatform_v1beta1_batch_prediction_job_instance_config_response.dart';
import 'google_cloud_aiplatform_v1beta1_batch_prediction_job_output_config_response.dart';
import 'google_cloud_aiplatform_v1beta1_batch_prediction_job_output_info_response.dart';
import 'google_cloud_aiplatform_v1beta1_completion_stats_response.dart';
import 'google_cloud_aiplatform_v1beta1_encryption_spec_response.dart';
import 'google_cloud_aiplatform_v1beta1_explanation_spec_response.dart';
import 'google_cloud_aiplatform_v1beta1_manual_batch_tuning_parameters_response.dart';
import 'google_cloud_aiplatform_v1beta1_model_monitoring_config_response.dart';
import 'google_cloud_aiplatform_v1beta1_model_monitoring_stats_anomalies_response.dart';
import 'google_cloud_aiplatform_v1beta1_resources_consumed_response.dart';
import 'google_cloud_aiplatform_v1beta1_unmanaged_container_model_response.dart';
import 'google_rpc_status_response_aiplatform_v1beta1.dart';

/// Result data returned by getBatchPredictionJob.
class const GetBatchPredictionJobAiplatformV1beta1Result({
  /// Statistics on completed and failed prediction instances.
  final GoogleCloudAiplatformV1beta1CompletionStatsResponse? completionStats,

  /// Time when the BatchPredictionJob was created.
  final String? createTime,

  /// The config of resources used by the Model during the batch prediction. If the Model supports DEDICATED_RESOURCES this config may be provided (and the job will use these resources), if the Model doesn't support AUTOMATIC_RESOURCES, this config must be provided.
  final GoogleCloudAiplatformV1beta1BatchDedicatedResourcesResponse?
  dedicatedResources,

  /// For custom-trained Models and AutoML Tabular Models, the container of the DeployedModel instances will send `stderr` and `stdout` streams to Cloud Logging by default. Please note that the logs incur cost, which are subject to [Cloud Logging pricing](https://cloud.google.com/logging/pricing). User can disable container logging by setting this flag to true.
  final bool? disableContainerLogging,

  /// The user-defined name of this BatchPredictionJob.
  final String? displayName,

  /// Customer-managed encryption key options for a BatchPredictionJob. If this is set, then all resources created by the BatchPredictionJob will be encrypted with the provided encryption key.
  final GoogleCloudAiplatformV1beta1EncryptionSpecResponse? encryptionSpec,

  /// Time when the BatchPredictionJob entered any of the following states: `JOB_STATE_SUCCEEDED`, `JOB_STATE_FAILED`, `JOB_STATE_CANCELLED`.
  final String? endTime,

  /// Only populated when the job's state is JOB_STATE_FAILED or JOB_STATE_CANCELLED.
  final GoogleRpcStatusResponseAiplatformV1beta1? error,

  /// Explanation configuration for this BatchPredictionJob. Can be specified only if generate_explanation is set to `true`. This value overrides the value of Model.explanation_spec. All fields of explanation_spec are optional in the request. If a field of the explanation_spec object is not populated, the corresponding field of the Model.explanation_spec object is inherited.
  final GoogleCloudAiplatformV1beta1ExplanationSpecResponse? explanationSpec,

  /// Generate explanation with the batch prediction results. When set to `true`, the batch prediction output changes based on the `predictions_format` field of the BatchPredictionJob.output_config object: * `bigquery`: output includes a column named `explanation`. The value is a struct that conforms to the Explanation object. * `jsonl`: The JSON objects on each line include an additional entry keyed `explanation`. The value of the entry is a JSON object that conforms to the Explanation object. * `csv`: Generating explanations for CSV format is not supported. If this field is set to true, either the Model.explanation_spec or explanation_spec must be populated.
  final bool? generateExplanation,

  /// Input configuration of the instances on which predictions are performed. The schema of any single instance may be specified via the Model's PredictSchemata's instance_schema_uri.
  final GoogleCloudAiplatformV1beta1BatchPredictionJobInputConfigResponse?
  inputConfig,

  /// Configuration for how to convert batch prediction input instances to the prediction instances that are sent to the Model.
  final GoogleCloudAiplatformV1beta1BatchPredictionJobInstanceConfigResponse?
  instanceConfig,

  /// The labels with user-defined metadata to organize BatchPredictionJobs. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. See https://goo.gl/xmQnxf for more information and examples of labels.
  final Map<String, String>? labels,

  /// Immutable. Parameters configuring the batch behavior. Currently only applicable when dedicated_resources are used (in other cases Vertex AI does the tuning itself).
  final GoogleCloudAiplatformV1beta1ManualBatchTuningParametersResponse?
  manualBatchTuningParameters,

  /// The name of the Model resource that produces the predictions via this job, must share the same ancestor Location. Starting this job has no impact on any existing deployments of the Model and their resources. Exactly one of model and unmanaged_container_model must be set. The model resource name may contain version id or version alias to specify the version. Example: `projects/{project}/locations/{location}/models/{model}@2` or `projects/{project}/locations/{location}/models/{model}@golden` if no version is specified, the default version will be deployed. The model resource could also be a publisher model. Example: `publishers/{publisher}/models/{model}` or `projects/{project}/locations/{location}/publishers/{publisher}/models/{model}`
  final String? model,

  /// Model monitoring config will be used for analysis model behaviors, based on the input and output to the batch prediction job, as well as the provided training dataset.
  final GoogleCloudAiplatformV1beta1ModelMonitoringConfigResponse?
  modelMonitoringConfig,

  /// Get batch prediction job monitoring statistics.
  final List<GoogleCloudAiplatformV1beta1ModelMonitoringStatsAnomaliesResponse>?
  modelMonitoringStatsAnomalies,

  /// The running status of the model monitoring pipeline.
  final GoogleRpcStatusResponseAiplatformV1beta1? modelMonitoringStatus,

  /// The parameters that govern the predictions. The schema of the parameters may be specified via the Model's PredictSchemata's parameters_schema_uri.
  final dynamic modelParameters,

  /// The version ID of the Model that produces the predictions via this job.
  final String? modelVersionId,

  /// Resource name of the BatchPredictionJob.
  final String? name,

  /// The Configuration specifying where output predictions should be written. The schema of any single prediction may be specified as a concatenation of Model's PredictSchemata's instance_schema_uri and prediction_schema_uri.
  final GoogleCloudAiplatformV1beta1BatchPredictionJobOutputConfigResponse?
  outputConfig,

  /// Information further describing the output of this job.
  final GoogleCloudAiplatformV1beta1BatchPredictionJobOutputInfoResponse?
  outputInfo,

  /// Partial failures encountered. For example, single files that can't be read. This field never exceeds 20 entries. Status details fields contain standard Google Cloud error details.
  final List<GoogleRpcStatusResponseAiplatformV1beta1>? partialFailures,

  /// Information about resources that had been consumed by this job. Provided in real time at best effort basis, as well as a final value once the job completes. Note: This field currently may be not populated for batch predictions that use AutoML Models.
  final GoogleCloudAiplatformV1beta1ResourcesConsumedResponse?
  resourcesConsumed,

  /// The service account that the DeployedModel's container runs as. If not specified, a system generated one will be used, which has minimal permissions and the custom container, if used, may not have enough permission to access other Google Cloud resources. Users deploying the Model must have the `iam.serviceAccounts.actAs` permission on this service account.
  final String? serviceAccount,

  /// Time when the BatchPredictionJob for the first time entered the `JOB_STATE_RUNNING` state.
  final String? startTime,

  /// The detailed state of the job.
  final String? state,

  /// Contains model information necessary to perform batch prediction without requiring uploading to model registry. Exactly one of model and unmanaged_container_model must be set.
  final GoogleCloudAiplatformV1beta1UnmanagedContainerModelResponse?
  unmanagedContainerModel,

  /// Time when the BatchPredictionJob was most recently updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completionStats': ?completionStats?.toMap(),
      'createTime': ?createTime,
      'dedicatedResources': ?dedicatedResources?.toMap(),
      'disableContainerLogging': ?disableContainerLogging,
      'displayName': ?displayName,
      'encryptionSpec': ?encryptionSpec?.toMap(),
      'endTime': ?endTime,
      'error': ?error?.toMap(),
      'explanationSpec': ?explanationSpec?.toMap(),
      'generateExplanation': ?generateExplanation,
      'inputConfig': ?inputConfig?.toMap(),
      'instanceConfig': ?instanceConfig?.toMap(),
      'labels': ?labels,
      'manualBatchTuningParameters': ?manualBatchTuningParameters?.toMap(),
      'model': ?model,
      'modelMonitoringConfig': ?modelMonitoringConfig?.toMap(),
      'modelMonitoringStatsAnomalies': ?switch (modelMonitoringStatsAnomalies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudAiplatformV1beta1ModelMonitoringStatsAnomaliesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'modelMonitoringStatus': ?modelMonitoringStatus?.toMap(),
      'modelParameters': ?modelParameters,
      'modelVersionId': ?modelVersionId,
      'name': ?name,
      'outputConfig': ?outputConfig?.toMap(),
      'outputInfo': ?outputInfo?.toMap(),
      'partialFailures': ?switch (partialFailures) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleRpcStatusResponseAiplatformV1beta1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourcesConsumed': ?resourcesConsumed?.toMap(),
      'serviceAccount': ?serviceAccount,
      'startTime': ?startTime,
      'state': ?state,
      'unmanagedContainerModel': ?unmanagedContainerModel?.toMap(),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completionStats: pulumi.decodeNullableObject(
        map['completionStats'],
        GoogleCloudAiplatformV1beta1CompletionStatsResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dedicatedResources: pulumi.decodeNullableObject(
        map['dedicatedResources'],
        GoogleCloudAiplatformV1beta1BatchDedicatedResourcesResponse.fromMap,
      ),
      disableContainerLogging: pulumi.decodeOptional(
        map['disableContainerLogging'],
        pulumi.decodeBool,
      ),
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
      explanationSpec: pulumi.decodeNullableObject(
        map['explanationSpec'],
        GoogleCloudAiplatformV1beta1ExplanationSpecResponse.fromMap,
      ),
      generateExplanation: pulumi.decodeOptional(
        map['generateExplanation'],
        pulumi.decodeBool,
      ),
      inputConfig: pulumi.decodeNullableObject(
        map['inputConfig'],
        GoogleCloudAiplatformV1beta1BatchPredictionJobInputConfigResponse
            .fromMap,
      ),
      instanceConfig: pulumi.decodeNullableObject(
        map['instanceConfig'],
        GoogleCloudAiplatformV1beta1BatchPredictionJobInstanceConfigResponse
            .fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      manualBatchTuningParameters: pulumi.decodeNullableObject(
        map['manualBatchTuningParameters'],
        GoogleCloudAiplatformV1beta1ManualBatchTuningParametersResponse.fromMap,
      ),
      model: pulumi.decodeOptional(map['model'], pulumi.decodeString),
      modelMonitoringConfig: pulumi.decodeNullableObject(
        map['modelMonitoringConfig'],
        GoogleCloudAiplatformV1beta1ModelMonitoringConfigResponse.fromMap,
      ),
      modelMonitoringStatsAnomalies: pulumi.decodeOptional(
        map['modelMonitoringStatsAnomalies'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1ModelMonitoringStatsAnomaliesResponse
              .fromMap,
        ),
      ),
      modelMonitoringStatus: pulumi.decodeNullableObject(
        map['modelMonitoringStatus'],
        GoogleRpcStatusResponseAiplatformV1beta1.fromMap,
      ),
      modelParameters: pulumi.decodeOptional(
        map['modelParameters'],
        (value) => value,
      ),
      modelVersionId: pulumi.decodeOptional(
        map['modelVersionId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outputConfig: pulumi.decodeNullableObject(
        map['outputConfig'],
        GoogleCloudAiplatformV1beta1BatchPredictionJobOutputConfigResponse
            .fromMap,
      ),
      outputInfo: pulumi.decodeNullableObject(
        map['outputInfo'],
        GoogleCloudAiplatformV1beta1BatchPredictionJobOutputInfoResponse
            .fromMap,
      ),
      partialFailures: pulumi.decodeOptional(
        map['partialFailures'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleRpcStatusResponseAiplatformV1beta1.fromMap,
        ),
      ),
      resourcesConsumed: pulumi.decodeNullableObject(
        map['resourcesConsumed'],
        GoogleCloudAiplatformV1beta1ResourcesConsumedResponse.fromMap,
      ),
      serviceAccount: pulumi.decodeOptional(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      unmanagedContainerModel: pulumi.decodeNullableObject(
        map['unmanagedContainerModel'],
        GoogleCloudAiplatformV1beta1UnmanagedContainerModelResponse.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
