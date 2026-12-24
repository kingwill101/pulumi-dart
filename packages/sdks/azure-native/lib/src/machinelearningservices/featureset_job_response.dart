// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_window_response.dart';

/// Dto object representing the feature set job
class FeaturesetJobResponse {
  /// Specifies the created date
  final pulumi.Input<String?>? createdDate;

  /// Specifies the display name
  final pulumi.Input<String?>? displayName;

  /// Specifies the duration
  final pulumi.Input<String?>? duration;

  /// Specifies the experiment id
  final pulumi.Input<String?>? experimentId;

  /// Specifies the backfill feature window to be materialized
  final pulumi.Input<FeatureWindowResponse?>? featureWindow;

  /// Specifies the job id
  final pulumi.Input<String?>? jobId;

  /// Specifies the job status
  final pulumi.Input<String?>? status;

  /// Specifies the tags if any
  final pulumi.Input<Map<String, String>?>? tags;

  /// Specifies the feature store job type
  final pulumi.Input<String?>? type;

  /// Creates a new [FeaturesetJobResponse].
  /// [createdDate] Specifies the created date
  /// [displayName] Specifies the display name
  /// [duration] Specifies the duration
  /// [experimentId] Specifies the experiment id
  /// [featureWindow] Specifies the backfill feature window to be materialized
  /// [jobId] Specifies the job id
  /// [status] Specifies the job status
  /// [tags] Specifies the tags if any
  /// [type] Specifies the feature store job type
  new({
    this.createdDate,
    this.displayName,
    this.duration,
    this.experimentId,
    this.featureWindow,
    this.jobId,
    pulumi.Input<String?>? status,
    this.tags,
    pulumi.Input<String?>? type,
  }) : status = status ?? pulumi.Input.fromValue('Unknown'),
       type = type ?? pulumi.Input.fromValue('RecurrentMaterialization');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdDate': ?createdDate,
      'displayName': ?displayName,
      'duration': ?duration,
      'experimentId': ?experimentId,
      'featureWindow':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureWindowResponse,
            Map<String, dynamic>
          >(featureWindow, (value) => value.toMap()),
      'jobId': ?jobId,
      'status': ?status,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdDate: pulumi.decodeOptionalInput(
        map['createdDate'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      experimentId: pulumi.decodeOptionalInput(
        map['experimentId'],
        pulumi.decodeString,
      ),
      featureWindow: pulumi.decodeOptionalObjectInput(
        map['featureWindow'],
        FeatureWindowResponse.fromMap,
      ),
      jobId: pulumi.decodeOptionalInput(map['jobId'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
