// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_encryption_spec.dart';
import 'google_cloud_aiplatform_v1beta1_gcs_destination.dart';
import 'google_cloud_aiplatform_v1beta1_model_deployment_monitoring_objective_config.dart';
import 'google_cloud_aiplatform_v1beta1_model_deployment_monitoring_schedule_config.dart';
import 'google_cloud_aiplatform_v1beta1_model_monitoring_alert_config.dart';
import 'google_cloud_aiplatform_v1beta1_sampling_strategy.dart';

/// {@template pulumi_aiplatform_v1beta1_model_deployment_monitoring_job_aiplatform_v1beta1_args_doc}
/// The set of arguments for ModelDeploymentMonitoringJob.
/// {@endtemplate}
/// {@macro pulumi_aiplatform_v1beta1_model_deployment_monitoring_job_aiplatform_v1beta1_args_doc}
class const ModelDeploymentMonitoringJobAiplatformV1beta1Args({
  /// YAML schema file uri describing the format of a single instance that you want Tensorflow Data Validation (TFDV) to analyze. If this field is empty, all the feature data types are inferred from predict_instance_schema_uri, meaning that TFDV will use the data in the exact format(data type) as prediction request/response. If there are any data type differences between predict instance and TFDV instance, this field can be used to override the schema. For models trained with Vertex AI, this field must be set as all the fields in predict instance formatted as string.
  final pulumi.Input<String?>? analysisInstanceSchemaUri,

  /// The user-defined name of the ModelDeploymentMonitoringJob. The name can be up to 128 characters long and can consist of any UTF-8 characters. Display name of a ModelDeploymentMonitoringJob.
  required final pulumi.Input<String> displayName,

  /// If true, the scheduled monitoring pipeline logs are sent to Google Cloud Logging, including pipeline status and anomalies detected. Please note the logs incur cost, which are subject to [Cloud Logging pricing](https://cloud.google.com/logging#pricing).
  final pulumi.Input<bool?>? enableMonitoringPipelineLogs,

  /// Customer-managed encryption key spec for a ModelDeploymentMonitoringJob. If set, this ModelDeploymentMonitoringJob and all sub-resources of this ModelDeploymentMonitoringJob will be secured by this key.
  final pulumi.Input<GoogleCloudAiplatformV1beta1EncryptionSpec?>?
  encryptionSpec,

  /// Endpoint resource name. Format: `projects/{project}/locations/{location}/endpoints/{endpoint}`
  required final pulumi.Input<String> endpoint,

  /// The labels with user-defined metadata to organize your ModelDeploymentMonitoringJob. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. See https://goo.gl/xmQnxf for more information and examples of labels.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// The TTL of BigQuery tables in user projects which stores logs. A day is the basic unit of the TTL and we take the ceil of TTL/86400(a day). e.g. { second: 3600} indicates ttl = 1 day.
  final pulumi.Input<String?>? logTtl,

  /// Sample Strategy for logging.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1SamplingStrategy>
  loggingSamplingStrategy,

  /// The config for monitoring objectives. This is a per DeployedModel config. Each DeployedModel needs to be configured separately.
  required final pulumi.Input<
    List<GoogleCloudAiplatformV1beta1ModelDeploymentMonitoringObjectiveConfig>
  >
  modelDeploymentMonitoringObjectiveConfigs,

  /// Schedule config for running the monitoring job.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1ModelDeploymentMonitoringScheduleConfig
  >
  modelDeploymentMonitoringScheduleConfig,

  /// Alert config for model monitoring.
  final pulumi.Input<GoogleCloudAiplatformV1beta1ModelMonitoringAlertConfig?>?
  modelMonitoringAlertConfig,

  /// YAML schema file uri describing the format of a single instance, which are given to format this Endpoint's prediction (and explanation). If not set, we will generate predict schema from collected predict requests.
  final pulumi.Input<String?>? predictInstanceSchemaUri,
  final pulumi.Input<String?>? project,

  /// Sample Predict instance, same format as PredictRequest.instances, this can be set as a replacement of ModelDeploymentMonitoringJob.predict_instance_schema_uri. If not set, we will generate predict schema from collected predict requests.
  final pulumi.Input<dynamic>? samplePredictInstance,

  /// Stats anomalies base folder path.
  final pulumi.Input<GoogleCloudAiplatformV1beta1GcsDestination?>?
  statsAnomaliesBaseDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysisInstanceSchemaUri': ?analysisInstanceSchemaUri,
      'displayName': displayName,
      'enableMonitoringPipelineLogs': ?enableMonitoringPipelineLogs,
      'encryptionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1EncryptionSpec,
            Map<String, dynamic>
          >(encryptionSpec, (value) => value.toMap()),
      'endpoint': endpoint,
      'labels': ?labels,
      'location': ?location,
      'logTtl': ?logTtl,
      'loggingSamplingStrategy':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1SamplingStrategy,
            Map<String, dynamic>
          >(loggingSamplingStrategy, (value) => value.toMap()),
      'modelDeploymentMonitoringObjectiveConfigs':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudAiplatformV1beta1ModelDeploymentMonitoringObjectiveConfig
            >,
            List<Map<String, dynamic>>
          >(
            modelDeploymentMonitoringObjectiveConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudAiplatformV1beta1ModelDeploymentMonitoringObjectiveConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'modelDeploymentMonitoringScheduleConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1ModelDeploymentMonitoringScheduleConfig,
            Map<String, dynamic>
          >(modelDeploymentMonitoringScheduleConfig, (value) => value.toMap()),
      'modelMonitoringAlertConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1ModelMonitoringAlertConfig,
            Map<String, dynamic>
          >(modelMonitoringAlertConfig, (value) => value.toMap()),
      'predictInstanceSchemaUri': ?predictInstanceSchemaUri,
      'project': ?project,
      'samplePredictInstance': ?samplePredictInstance,
      'statsAnomaliesBaseDirectory':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1GcsDestination,
            Map<String, dynamic>
          >(statsAnomaliesBaseDirectory, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysisInstanceSchemaUri: pulumi.decodeOptionalInput(
        map['analysisInstanceSchemaUri'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enableMonitoringPipelineLogs: pulumi.decodeOptionalInput(
        map['enableMonitoringPipelineLogs'],
        pulumi.decodeBool,
      ),
      encryptionSpec: pulumi.decodeOptionalObjectInput(
        map['encryptionSpec'],
        GoogleCloudAiplatformV1beta1EncryptionSpec.fromMap,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logTtl: pulumi.decodeOptionalInput(map['logTtl'], pulumi.decodeString),
      loggingSamplingStrategy: pulumi.decodeObjectInput(
        map['loggingSamplingStrategy'],
        GoogleCloudAiplatformV1beta1SamplingStrategy.fromMap,
      ),
      modelDeploymentMonitoringObjectiveConfigs: pulumi.decodeInput(
        map['modelDeploymentMonitoringObjectiveConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1ModelDeploymentMonitoringObjectiveConfig
              .fromMap,
        ),
      ),
      modelDeploymentMonitoringScheduleConfig: pulumi.decodeObjectInput(
        map['modelDeploymentMonitoringScheduleConfig'],
        GoogleCloudAiplatformV1beta1ModelDeploymentMonitoringScheduleConfig
            .fromMap,
      ),
      modelMonitoringAlertConfig: pulumi.decodeOptionalObjectInput(
        map['modelMonitoringAlertConfig'],
        GoogleCloudAiplatformV1beta1ModelMonitoringAlertConfig.fromMap,
      ),
      predictInstanceSchemaUri: pulumi.decodeOptionalInput(
        map['predictInstanceSchemaUri'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      samplePredictInstance: pulumi.decodeOptionalInput(
        map['samplePredictInstance'],
        (value) => value,
      ),
      statsAnomaliesBaseDirectory: pulumi.decodeOptionalObjectInput(
        map['statsAnomaliesBaseDirectory'],
        GoogleCloudAiplatformV1beta1GcsDestination.fromMap,
      ),
    );
  }
}
