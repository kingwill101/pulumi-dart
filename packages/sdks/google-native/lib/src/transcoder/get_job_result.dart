// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_config_response.dart';
import 'status_response.dart';

/// Result data returned by getJob.
class const GetJobResult({
  /// The processing priority of a batch job. This field can only be set for batch mode jobs. The default value is 0. This value cannot be negative. Higher values correspond to higher priorities for the job.
  final int? batchModePriority,

  /// The configuration for this job.
  final JobConfigResponse? config,

  /// The time the job was created.
  final String? createTime,

  /// The time the transcoding finished.
  final String? endTime,

  /// An error object that describes the reason for the failure. This property is always present when ProcessingState is `FAILED`.
  final StatusResponse? error,

  /// Input only. Specify the `input_uri` to populate empty `uri` fields in each element of `Job.config.inputs` or `JobTemplate.config.inputs` when using template. URI of the media. Input files must be at least 5 seconds in duration and stored in Cloud Storage (for example, `gs://bucket/inputs/file.mp4`). See [Supported input and output formats](https://cloud.google.com/transcoder/docs/concepts/supported-input-and-output-formats).
  final String? inputUri,

  /// The labels associated with this job. You can use these to organize and group your jobs.
  final Map<String, String>? labels,

  /// The processing mode of the job. The default is `PROCESSING_MODE_INTERACTIVE`.
  final String? mode,

  /// The resource name of the job. Format: `projects/{project_number}/locations/{location}/jobs/{job}`
  final String? name,

  /// Optional. The optimization strategy of the job. The default is `AUTODETECT`.
  final String? optimization,

  /// Input only. Specify the `output_uri` to populate an empty `Job.config.output.uri` or `JobTemplate.config.output.uri` when using template. URI for the output file(s). For example, `gs://my-bucket/outputs/`. See [Supported input and output formats](https://cloud.google.com/transcoder/docs/concepts/supported-input-and-output-formats).
  final String? outputUri,

  /// The time the transcoding started.
  final String? startTime,

  /// The current state of the job.
  final String? state,

  /// Input only. Specify the `template_id` to use for populating `Job.config`. The default is `preset/web-hd`, which is the only supported preset. User defined JobTemplate: `{job_template_id}`
  final String? templateId,

  /// Job time to live value in days, which will be effective after job completion. Job should be deleted automatically after the given TTL. Enter a value between 1 and 90. The default is 30.
  final int? ttlAfterCompletionDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchModePriority': ?batchModePriority,
      'config': ?config?.toMap(),
      'createTime': ?createTime,
      'endTime': ?endTime,
      'error': ?error?.toMap(),
      'inputUri': ?inputUri,
      'labels': ?labels,
      'mode': ?mode,
      'name': ?name,
      'optimization': ?optimization,
      'outputUri': ?outputUri,
      'startTime': ?startTime,
      'state': ?state,
      'templateId': ?templateId,
      'ttlAfterCompletionDays': ?ttlAfterCompletionDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchModePriority: pulumi.decodeOptional(
        map['batchModePriority'],
        pulumi.decodeInt,
      ),
      config: pulumi.decodeNullableObject(
        map['config'],
        JobConfigResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      error: pulumi.decodeNullableObject(map['error'], StatusResponse.fromMap),
      inputUri: pulumi.decodeOptional(map['inputUri'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      optimization: pulumi.decodeOptional(
        map['optimization'],
        pulumi.decodeString,
      ),
      outputUri: pulumi.decodeOptional(map['outputUri'], pulumi.decodeString),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      templateId: pulumi.decodeOptional(map['templateId'], pulumi.decodeString),
      ttlAfterCompletionDays: pulumi.decodeOptional(
        map['ttlAfterCompletionDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
