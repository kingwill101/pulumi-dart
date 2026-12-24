// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_ml_v1_prediction_input_response.dart';
import 'google_cloud_ml_v1_prediction_output_response.dart';
import 'google_cloud_ml_v1_training_input_response.dart';
import 'google_cloud_ml_v1_training_output_response.dart';

/// Result data returned by getJob.
class const GetJobResult({
  /// When the job was created.
  final String? createTime,

  /// When the job processing was completed.
  final String? endTime,

  /// The details of a failure or a cancellation.
  final String? errorMessage,

  /// `etag` is used for optimistic concurrency control as a way to help prevent simultaneous updates of a job from overwriting each other. It is strongly suggested that systems make use of the `etag` in the read-modify-write cycle to perform job updates in order to avoid race conditions: An `etag` is returned in the response to `GetJob`, and systems are expected to put that etag in the request to `UpdateJob` to ensure that their change will be applied to the same version of the job.
  final String? etag,

  /// The user-specified id of the job.
  final String? jobId,

  /// It's only effect when the job is in QUEUED state. If it's positive, it indicates the job's position in the job scheduler. It's 0 when the job is already scheduled.
  final String? jobPosition,

  /// Optional. One or more labels that you can add, to organize your jobs. Each label is a key-value pair, where both the key and the value are arbitrary strings that you supply. For more information, see the documentation on using labels.
  final Map<String, String>? labels,

  /// Input parameters to create a prediction job.
  final GoogleCloudMlV1PredictionInputResponse? predictionInput,

  /// The current prediction job result.
  final GoogleCloudMlV1PredictionOutputResponse? predictionOutput,

  /// When the job processing was started.
  final String? startTime,

  /// The detailed state of a job.
  final String? state,

  /// Input parameters to create a training job.
  final GoogleCloudMlV1TrainingInputResponse? trainingInput,

  /// The current training job result.
  final GoogleCloudMlV1TrainingOutputResponse? trainingOutput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'endTime': ?endTime,
      'errorMessage': ?errorMessage,
      'etag': ?etag,
      'jobId': ?jobId,
      'jobPosition': ?jobPosition,
      'labels': ?labels,
      'predictionInput': ?predictionInput?.toMap(),
      'predictionOutput': ?predictionOutput?.toMap(),
      'startTime': ?startTime,
      'state': ?state,
      'trainingInput': ?trainingInput?.toMap(),
      'trainingOutput': ?trainingOutput?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      errorMessage: pulumi.decodeOptional(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      jobId: pulumi.decodeOptional(map['jobId'], pulumi.decodeString),
      jobPosition: pulumi.decodeOptional(
        map['jobPosition'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      predictionInput: pulumi.decodeNullableObject(
        map['predictionInput'],
        GoogleCloudMlV1PredictionInputResponse.fromMap,
      ),
      predictionOutput: pulumi.decodeNullableObject(
        map['predictionOutput'],
        GoogleCloudMlV1PredictionOutputResponse.fromMap,
      ),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      trainingInput: pulumi.decodeNullableObject(
        map['trainingInput'],
        GoogleCloudMlV1TrainingInputResponse.fromMap,
      ),
      trainingOutput: pulumi.decodeNullableObject(
        map['trainingOutput'],
        GoogleCloudMlV1TrainingOutputResponse.fromMap,
      ),
    );
  }
}
