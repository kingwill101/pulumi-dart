// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes metadata for a TensorboardTimeSeries.
class const GoogleCloudAiplatformV1beta1TensorboardTimeSeriesMetadataResponse({
  /// The largest blob sequence length (number of blobs) of all data points in this time series, if its ValueType is BLOB_SEQUENCE.
  required final pulumi.Input<String> maxBlobSequenceLength,

  /// Max step index of all data points within a TensorboardTimeSeries.
  required final pulumi.Input<String> maxStep,

  /// Max wall clock timestamp of all data points within a TensorboardTimeSeries.
  required final pulumi.Input<String> maxWallTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxBlobSequenceLength': maxBlobSequenceLength,
      'maxStep': maxStep,
      'maxWallTime': maxWallTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxBlobSequenceLength: pulumi.decodeInput(
        map['maxBlobSequenceLength'],
        pulumi.decodeString,
      ),
      maxStep: pulumi.decodeInput(map['maxStep'], pulumi.decodeString),
      maxWallTime: pulumi.decodeInput(map['maxWallTime'], pulumi.decodeString),
    );
  }
}
