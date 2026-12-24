// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This profile allows the customers to customize the rolling update.
class const UpdateProfileRollingUpdateProfileResponse({
  /// Default is false. If set to true, the CGs will be updated in-place instead of creating new CG and deleting old ones.
  final pulumi.Input<bool?>? inPlaceUpdate,

  /// Maximum percentage of total Container Groups which can be updated simultaneously by rolling update in one batch.
  final pulumi.Input<int?>? maxBatchPercent,

  /// Maximum percentage of the updated Container Groups which can be in unhealthy state after each batch is updated.
  final pulumi.Input<int?>? maxUnhealthyPercent,

  /// The wait time between batches after completing the one batch of the rolling update and starting the next batch. The time duration should be specified in ISO 8601 format for duration.
  final pulumi.Input<String?>? pauseTimeBetweenBatches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inPlaceUpdate': ?inPlaceUpdate,
      'maxBatchPercent': ?maxBatchPercent,
      'maxUnhealthyPercent': ?maxUnhealthyPercent,
      'pauseTimeBetweenBatches': ?pauseTimeBetweenBatches,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inPlaceUpdate: pulumi.decodeOptionalInput(
        map['inPlaceUpdate'],
        pulumi.decodeBool,
      ),
      maxBatchPercent: pulumi.decodeOptionalInput(
        map['maxBatchPercent'],
        pulumi.decodeInt,
      ),
      maxUnhealthyPercent: pulumi.decodeOptionalInput(
        map['maxUnhealthyPercent'],
        pulumi.decodeInt,
      ),
      pauseTimeBetweenBatches: pulumi.decodeOptionalInput(
        map['pauseTimeBetweenBatches'],
        pulumi.decodeString,
      ),
    );
  }
}
