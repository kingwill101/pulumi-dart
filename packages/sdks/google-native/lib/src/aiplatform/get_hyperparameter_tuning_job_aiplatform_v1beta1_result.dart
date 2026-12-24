// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_custom_job_spec_response.dart';
import 'google_cloud_aiplatform_v1beta1_encryption_spec_response.dart';
import 'google_cloud_aiplatform_v1beta1_study_spec_response.dart';
import 'google_cloud_aiplatform_v1beta1_trial_response.dart';
import 'google_rpc_status_response_aiplatform_v1beta1.dart';

/// Result data returned by getHyperparameterTuningJob.
class const GetHyperparameterTuningJobAiplatformV1beta1Result({
  /// Time when the HyperparameterTuningJob was created.
  final String? createTime,

  /// The display name of the HyperparameterTuningJob. The name can be up to 128 characters long and can consist of any UTF-8 characters.
  final String? displayName,

  /// Customer-managed encryption key options for a HyperparameterTuningJob. If this is set, then all resources created by the HyperparameterTuningJob will be encrypted with the provided encryption key.
  final GoogleCloudAiplatformV1beta1EncryptionSpecResponse? encryptionSpec,

  /// Time when the HyperparameterTuningJob entered any of the following states: `JOB_STATE_SUCCEEDED`, `JOB_STATE_FAILED`, `JOB_STATE_CANCELLED`.
  final String? endTime,

  /// Only populated when job's state is JOB_STATE_FAILED or JOB_STATE_CANCELLED.
  final GoogleRpcStatusResponseAiplatformV1beta1? error,

  /// The labels with user-defined metadata to organize HyperparameterTuningJobs. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. See https://goo.gl/xmQnxf for more information and examples of labels.
  final Map<String, String>? labels,

  /// The number of failed Trials that need to be seen before failing the HyperparameterTuningJob. If set to 0, Vertex AI decides how many Trials must fail before the whole job fails.
  final int? maxFailedTrialCount,

  /// The desired total number of Trials.
  final int? maxTrialCount,

  /// Resource name of the HyperparameterTuningJob.
  final String? name,

  /// The desired number of Trials to run in parallel.
  final int? parallelTrialCount,

  /// Time when the HyperparameterTuningJob for the first time entered the `JOB_STATE_RUNNING` state.
  final String? startTime,

  /// The detailed state of the job.
  final String? state,

  /// Study configuration of the HyperparameterTuningJob.
  final GoogleCloudAiplatformV1beta1StudySpecResponse? studySpec,

  /// The spec of a trial job. The same spec applies to the CustomJobs created in all the trials.
  final GoogleCloudAiplatformV1beta1CustomJobSpecResponse? trialJobSpec,

  /// Trials of the HyperparameterTuningJob.
  final List<GoogleCloudAiplatformV1beta1TrialResponse>? trials,

  /// Time when the HyperparameterTuningJob was most recently updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'displayName': ?displayName,
      'encryptionSpec': ?encryptionSpec?.toMap(),
      'endTime': ?endTime,
      'error': ?error?.toMap(),
      'labels': ?labels,
      'maxFailedTrialCount': ?maxFailedTrialCount,
      'maxTrialCount': ?maxTrialCount,
      'name': ?name,
      'parallelTrialCount': ?parallelTrialCount,
      'startTime': ?startTime,
      'state': ?state,
      'studySpec': ?studySpec?.toMap(),
      'trialJobSpec': ?trialJobSpec?.toMap(),
      'trials': ?switch (trials) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudAiplatformV1beta1TrialResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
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
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      maxFailedTrialCount: pulumi.decodeOptional(
        map['maxFailedTrialCount'],
        pulumi.decodeInt,
      ),
      maxTrialCount: pulumi.decodeOptional(
        map['maxTrialCount'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parallelTrialCount: pulumi.decodeOptional(
        map['parallelTrialCount'],
        pulumi.decodeInt,
      ),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      studySpec: pulumi.decodeNullableObject(
        map['studySpec'],
        GoogleCloudAiplatformV1beta1StudySpecResponse.fromMap,
      ),
      trialJobSpec: pulumi.decodeNullableObject(
        map['trialJobSpec'],
        GoogleCloudAiplatformV1beta1CustomJobSpecResponse.fromMap,
      ),
      trials: pulumi.decodeOptional(
        map['trials'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1TrialResponse.fromMap,
        ),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
