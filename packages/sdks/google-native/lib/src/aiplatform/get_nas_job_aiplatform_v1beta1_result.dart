// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_encryption_spec_response.dart';
import 'google_cloud_aiplatform_v1beta1_nas_job_output_response.dart';
import 'google_cloud_aiplatform_v1beta1_nas_job_spec_response.dart';
import 'google_rpc_status_response_aiplatform_v1beta1.dart';

/// Result data returned by getNasJob.
class const GetNasJobAiplatformV1beta1Result({
  /// Time when the NasJob was created.
  final String? createTime,

  /// The display name of the NasJob. The name can be up to 128 characters long and can consist of any UTF-8 characters.
  final String? displayName,

  /// Optional. Enable a separation of Custom model training and restricted image training for tenant project.
  final bool? enableRestrictedImageTraining,

  /// Customer-managed encryption key options for a NasJob. If this is set, then all resources created by the NasJob will be encrypted with the provided encryption key.
  final GoogleCloudAiplatformV1beta1EncryptionSpecResponse? encryptionSpec,

  /// Time when the NasJob entered any of the following states: `JOB_STATE_SUCCEEDED`, `JOB_STATE_FAILED`, `JOB_STATE_CANCELLED`.
  final String? endTime,

  /// Only populated when job's state is JOB_STATE_FAILED or JOB_STATE_CANCELLED.
  final GoogleRpcStatusResponseAiplatformV1beta1? error,

  /// The labels with user-defined metadata to organize NasJobs. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. See https://goo.gl/xmQnxf for more information and examples of labels.
  final Map<String, String>? labels,

  /// Resource name of the NasJob.
  final String? name,

  /// Output of the NasJob.
  final GoogleCloudAiplatformV1beta1NasJobOutputResponse? nasJobOutput,

  /// The specification of a NasJob.
  final GoogleCloudAiplatformV1beta1NasJobSpecResponse? nasJobSpec,

  /// Time when the NasJob for the first time entered the `JOB_STATE_RUNNING` state.
  final String? startTime,

  /// The detailed state of the job.
  final String? state,

  /// Time when the NasJob was most recently updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'displayName': ?displayName,
      'enableRestrictedImageTraining': ?enableRestrictedImageTraining,
      'encryptionSpec': ?encryptionSpec?.toMap(),
      'endTime': ?endTime,
      'error': ?error?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'nasJobOutput': ?nasJobOutput?.toMap(),
      'nasJobSpec': ?nasJobSpec?.toMap(),
      'startTime': ?startTime,
      'state': ?state,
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
      enableRestrictedImageTraining: pulumi.decodeOptional(
        map['enableRestrictedImageTraining'],
        pulumi.decodeBool,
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
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nasJobOutput: pulumi.decodeNullableObject(
        map['nasJobOutput'],
        GoogleCloudAiplatformV1beta1NasJobOutputResponse.fromMap,
      ),
      nasJobSpec: pulumi.decodeNullableObject(
        map['nasJobSpec'],
        GoogleCloudAiplatformV1beta1NasJobSpecResponse.fromMap,
      ),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
