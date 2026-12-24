// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_encryption_spec_response.dart';
import 'google_cloud_aiplatform_v1beta1_gcs_destination_response.dart';
import 'google_cloud_aiplatform_v1beta1_model_deployment_monitoring_big_query_table_response.dart';
import 'google_cloud_aiplatform_v1beta1_model_deployment_monitoring_job_latest_monitoring_pipeline_metadata_response.dart';
import 'google_cloud_aiplatform_v1beta1_model_deployment_monitoring_objective_config_response.dart';
import 'google_cloud_aiplatform_v1beta1_model_deployment_monitoring_schedule_config_response.dart';
import 'google_cloud_aiplatform_v1beta1_model_monitoring_alert_config_response.dart';
import 'google_cloud_aiplatform_v1beta1_sampling_strategy_response.dart';
import 'google_rpc_status_response_aiplatform_v1beta1.dart';

/// Result data returned by getModelDeploymentMonitoringJob.
class const GetModelDeploymentMonitoringJobAiplatformV1beta1Result({
  /// YAML schema file uri describing the format of a single instance that you want Tensorflow Data Validation (TFDV) to analyze. If this field is empty, all the feature data types are inferred from predict_instance_schema_uri, meaning that TFDV will use the data in the exact format(data type) as prediction request/response. If there are any data type differences between predict instance and TFDV instance, this field can be used to override the schema. For models trained with Vertex AI, this field must be set as all the fields in predict instance formatted as string.
  final String? analysisInstanceSchemaUri,

  /// The created bigquery tables for the job under customer project. Customer could do their own query & analysis. There could be 4 log tables in maximum: 1. Training data logging predict request/response 2. Serving data logging predict request/response
  final List<
    GoogleCloudAiplatformV1beta1ModelDeploymentMonitoringBigQueryTableResponse
  >?
  bigqueryTables,

  /// Timestamp when this ModelDeploymentMonitoringJob was created.
  final String? createTime,

  /// The user-defined name of the ModelDeploymentMonitoringJob. The name can be up to 128 characters long and can consist of any UTF-8 characters. Display name of a ModelDeploymentMonitoringJob.
  final String? displayName,

  /// If true, the scheduled monitoring pipeline logs are sent to Google Cloud Logging, including pipeline status and anomalies detected. Please note the logs incur cost, which are subject to [Cloud Logging pricing](https://cloud.google.com/logging#pricing).
  final bool? enableMonitoringPipelineLogs,

  /// Customer-managed encryption key spec for a ModelDeploymentMonitoringJob. If set, this ModelDeploymentMonitoringJob and all sub-resources of this ModelDeploymentMonitoringJob will be secured by this key.
  final GoogleCloudAiplatformV1beta1EncryptionSpecResponse? encryptionSpec,

  /// Endpoint resource name. Format: `projects/{project}/locations/{location}/endpoints/{endpoint}`
  final String? endpoint,

  /// Only populated when the job's state is `JOB_STATE_FAILED` or `JOB_STATE_CANCELLED`.
  final GoogleRpcStatusResponseAiplatformV1beta1? error,

  /// The labels with user-defined metadata to organize your ModelDeploymentMonitoringJob. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. See https://goo.gl/xmQnxf for more information and examples of labels.
  final Map<String, String>? labels,

  /// Latest triggered monitoring pipeline metadata.
  final GoogleCloudAiplatformV1beta1ModelDeploymentMonitoringJobLatestMonitoringPipelineMetadataResponse?
  latestMonitoringPipelineMetadata,

  /// The TTL of BigQuery tables in user projects which stores logs. A day is the basic unit of the TTL and we take the ceil of TTL/86400(a day). e.g. { second: 3600} indicates ttl = 1 day.
  final String? logTtl,

  /// Sample Strategy for logging.
  final GoogleCloudAiplatformV1beta1SamplingStrategyResponse?
  loggingSamplingStrategy,

  /// The config for monitoring objectives. This is a per DeployedModel config. Each DeployedModel needs to be configured separately.
  final List<
    GoogleCloudAiplatformV1beta1ModelDeploymentMonitoringObjectiveConfigResponse
  >?
  modelDeploymentMonitoringObjectiveConfigs,

  /// Schedule config for running the monitoring job.
  final GoogleCloudAiplatformV1beta1ModelDeploymentMonitoringScheduleConfigResponse?
  modelDeploymentMonitoringScheduleConfig,

  /// Alert config for model monitoring.
  final GoogleCloudAiplatformV1beta1ModelMonitoringAlertConfigResponse?
  modelMonitoringAlertConfig,

  /// Resource name of a ModelDeploymentMonitoringJob.
  final String? name,

  /// Timestamp when this monitoring pipeline will be scheduled to run for the next round.
  final String? nextScheduleTime,

  /// YAML schema file uri describing the format of a single instance, which are given to format this Endpoint's prediction (and explanation). If not set, we will generate predict schema from collected predict requests.
  final String? predictInstanceSchemaUri,

  /// Sample Predict instance, same format as PredictRequest.instances, this can be set as a replacement of ModelDeploymentMonitoringJob.predict_instance_schema_uri. If not set, we will generate predict schema from collected predict requests.
  final dynamic samplePredictInstance,

  /// Schedule state when the monitoring job is in Running state.
  final String? scheduleState,

  /// The detailed state of the monitoring job. When the job is still creating, the state will be 'PENDING'. Once the job is successfully created, the state will be 'RUNNING'. Pause the job, the state will be 'PAUSED'. Resume the job, the state will return to 'RUNNING'.
  final String? state,

  /// Stats anomalies base folder path.
  final GoogleCloudAiplatformV1beta1GcsDestinationResponse?
  statsAnomaliesBaseDirectory,

  /// Timestamp when this ModelDeploymentMonitoringJob was updated most recently.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysisInstanceSchemaUri': ?analysisInstanceSchemaUri,
      'bigqueryTables': ?switch (bigqueryTables) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudAiplatformV1beta1ModelDeploymentMonitoringBigQueryTableResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createTime': ?createTime,
      'displayName': ?displayName,
      'enableMonitoringPipelineLogs': ?enableMonitoringPipelineLogs,
      'encryptionSpec': ?encryptionSpec?.toMap(),
      'endpoint': ?endpoint,
      'error': ?error?.toMap(),
      'labels': ?labels,
      'latestMonitoringPipelineMetadata': ?latestMonitoringPipelineMetadata
          ?.toMap(),
      'logTtl': ?logTtl,
      'loggingSamplingStrategy': ?loggingSamplingStrategy?.toMap(),
      'modelDeploymentMonitoringObjectiveConfigs':
          ?switch (modelDeploymentMonitoringObjectiveConfigs) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GoogleCloudAiplatformV1beta1ModelDeploymentMonitoringObjectiveConfigResponse,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'modelDeploymentMonitoringScheduleConfig':
          ?modelDeploymentMonitoringScheduleConfig?.toMap(),
      'modelMonitoringAlertConfig': ?modelMonitoringAlertConfig?.toMap(),
      'name': ?name,
      'nextScheduleTime': ?nextScheduleTime,
      'predictInstanceSchemaUri': ?predictInstanceSchemaUri,
      'samplePredictInstance': ?samplePredictInstance,
      'scheduleState': ?scheduleState,
      'state': ?state,
      'statsAnomaliesBaseDirectory': ?statsAnomaliesBaseDirectory?.toMap(),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysisInstanceSchemaUri: pulumi.decodeOptional(
        map['analysisInstanceSchemaUri'],
        pulumi.decodeString,
      ),
      bigqueryTables: pulumi.decodeOptional(
        map['bigqueryTables'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1ModelDeploymentMonitoringBigQueryTableResponse
              .fromMap,
        ),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      enableMonitoringPipelineLogs: pulumi.decodeOptional(
        map['enableMonitoringPipelineLogs'],
        pulumi.decodeBool,
      ),
      encryptionSpec: pulumi.decodeNullableObject(
        map['encryptionSpec'],
        GoogleCloudAiplatformV1beta1EncryptionSpecResponse.fromMap,
      ),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      error: pulumi.decodeNullableObject(
        map['error'],
        GoogleRpcStatusResponseAiplatformV1beta1.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      latestMonitoringPipelineMetadata: pulumi.decodeNullableObject(
        map['latestMonitoringPipelineMetadata'],
        GoogleCloudAiplatformV1beta1ModelDeploymentMonitoringJobLatestMonitoringPipelineMetadataResponse
            .fromMap,
      ),
      logTtl: pulumi.decodeOptional(map['logTtl'], pulumi.decodeString),
      loggingSamplingStrategy: pulumi.decodeNullableObject(
        map['loggingSamplingStrategy'],
        GoogleCloudAiplatformV1beta1SamplingStrategyResponse.fromMap,
      ),
      modelDeploymentMonitoringObjectiveConfigs: pulumi.decodeOptional(
        map['modelDeploymentMonitoringObjectiveConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1ModelDeploymentMonitoringObjectiveConfigResponse
              .fromMap,
        ),
      ),
      modelDeploymentMonitoringScheduleConfig: pulumi.decodeNullableObject(
        map['modelDeploymentMonitoringScheduleConfig'],
        GoogleCloudAiplatformV1beta1ModelDeploymentMonitoringScheduleConfigResponse
            .fromMap,
      ),
      modelMonitoringAlertConfig: pulumi.decodeNullableObject(
        map['modelMonitoringAlertConfig'],
        GoogleCloudAiplatformV1beta1ModelMonitoringAlertConfigResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nextScheduleTime: pulumi.decodeOptional(
        map['nextScheduleTime'],
        pulumi.decodeString,
      ),
      predictInstanceSchemaUri: pulumi.decodeOptional(
        map['predictInstanceSchemaUri'],
        pulumi.decodeString,
      ),
      samplePredictInstance: pulumi.decodeOptional(
        map['samplePredictInstance'],
        (value) => value,
      ),
      scheduleState: pulumi.decodeOptional(
        map['scheduleState'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      statsAnomaliesBaseDirectory: pulumi.decodeNullableObject(
        map['statsAnomaliesBaseDirectory'],
        GoogleCloudAiplatformV1beta1GcsDestinationResponse.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
