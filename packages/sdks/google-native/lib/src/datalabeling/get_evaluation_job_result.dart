// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datalabeling_v1beta1_attempt_response.dart';
import 'google_cloud_datalabeling_v1beta1_evaluation_job_config_response.dart';

/// Result data returned by getEvaluationJob.
class const GetEvaluationJobResult({
  /// Name of the AnnotationSpecSet describing all the labels that your machine learning model outputs. You must create this resource before you create an evaluation job and provide its name in the following format: "projects/{project_id}/annotationSpecSets/{annotation_spec_set_id}"
  final String? annotationSpecSet,

  /// Every time the evaluation job runs and an error occurs, the failed attempt is appended to this array.
  final List<GoogleCloudDatalabelingV1beta1AttemptResponse>? attempts,

  /// Timestamp of when this evaluation job was created.
  final String? createTime,

  /// Description of the job. The description can be up to 25,000 characters long.
  final String? description,

  /// Configuration details for the evaluation job.
  final GoogleCloudDatalabelingV1beta1EvaluationJobConfigResponse?
  evaluationJobConfig,

  /// Whether you want Data Labeling Service to provide ground truth labels for prediction input. If you want the service to assign human labelers to annotate your data, set this to `true`. If you want to provide your own ground truth labels in the evaluation job's BigQuery table, set this to `false`.
  final bool? labelMissingGroundTruth,

  /// The [AI Platform Prediction model version](/ml-engine/docs/prediction-overview) to be evaluated. Prediction input and output is sampled from this model version. When creating an evaluation job, specify the model version in the following format: "projects/{project_id}/models/{model_name}/versions/{version_name}" There can only be one evaluation job per model version.
  final String? modelVersion,

  /// After you create a job, Data Labeling Service assigns a name to the job with the following format: "projects/{project_id}/evaluationJobs/ {evaluation_job_id}"
  final String? name,

  /// Describes the interval at which the job runs. This interval must be at least 1 day, and it is rounded to the nearest day. For example, if you specify a 50-hour interval, the job runs every 2 days. You can provide the schedule in [crontab format](/scheduler/docs/configuring/cron-job-schedules) or in an [English-like format](/appengine/docs/standard/python/config/cronref#schedule_format). Regardless of what you specify, the job will run at 10:00 AM UTC. Only the interval from this schedule is used, not the specific time of day.
  final String? schedule,

  /// Describes the current state of the job.
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotationSpecSet': ?annotationSpecSet,
      'attempts': ?switch (attempts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDatalabelingV1beta1AttemptResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createTime': ?createTime,
      'description': ?description,
      'evaluationJobConfig': ?evaluationJobConfig?.toMap(),
      'labelMissingGroundTruth': ?labelMissingGroundTruth,
      'modelVersion': ?modelVersion,
      'name': ?name,
      'schedule': ?schedule,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotationSpecSet: pulumi.decodeOptional(
        map['annotationSpecSet'],
        pulumi.decodeString,
      ),
      attempts: pulumi.decodeOptional(
        map['attempts'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDatalabelingV1beta1AttemptResponse.fromMap,
        ),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      evaluationJobConfig: pulumi.decodeNullableObject(
        map['evaluationJobConfig'],
        GoogleCloudDatalabelingV1beta1EvaluationJobConfigResponse.fromMap,
      ),
      labelMissingGroundTruth: pulumi.decodeOptional(
        map['labelMissingGroundTruth'],
        pulumi.decodeBool,
      ),
      modelVersion: pulumi.decodeOptional(
        map['modelVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      schedule: pulumi.decodeOptional(map['schedule'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
