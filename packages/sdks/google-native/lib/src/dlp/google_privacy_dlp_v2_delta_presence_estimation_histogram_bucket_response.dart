// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_delta_presence_estimation_quasi_id_values_response.dart';

/// A DeltaPresenceEstimationHistogramBucket message with the following values: min_probability: 0.1 max_probability: 0.2 frequency: 42 means that there are 42 records for which δ is in [0.1, 0.2). An important particular case is when min_probability = max_probability = 1: then, every individual who shares this quasi-identifier combination is in the dataset.
class const GooglePrivacyDlpV2DeltaPresenceEstimationHistogramBucketResponse({
  /// Number of records within these probability bounds.
  required final pulumi.Input<String> bucketSize,

  /// Total number of distinct quasi-identifier tuple values in this bucket.
  required final pulumi.Input<String> bucketValueCount,

  /// Sample of quasi-identifier tuple values in this bucket. The total number of classes returned per bucket is capped at 20.
  required final pulumi.Input<
    List<GooglePrivacyDlpV2DeltaPresenceEstimationQuasiIdValuesResponse>
  >
  bucketValues,

  /// Always greater than or equal to min_probability.
  required final pulumi.Input<double> maxProbability,

  /// Between 0 and 1.
  required final pulumi.Input<double> minProbability,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketSize': bucketSize,
      'bucketValueCount': bucketValueCount,
      'bucketValues':
          pulumi.Input.mapInputValue<
            List<
              GooglePrivacyDlpV2DeltaPresenceEstimationQuasiIdValuesResponse
            >,
            List<Map<String, dynamic>>
          >(
            bucketValues,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2DeltaPresenceEstimationQuasiIdValuesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxProbability': maxProbability,
      'minProbability': minProbability,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketSize: pulumi.decodeInput(map['bucketSize'], pulumi.decodeString),
      bucketValueCount: pulumi.decodeInput(
        map['bucketValueCount'],
        pulumi.decodeString,
      ),
      bucketValues: pulumi.decodeInput(
        map['bucketValues'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2DeltaPresenceEstimationQuasiIdValuesResponse
              .fromMap,
        ),
      ),
      maxProbability: pulumi.decodeInput(
        map['maxProbability'],
        pulumi.decodeNumber,
      ),
      minProbability: pulumi.decodeInput(
        map['minProbability'],
        pulumi.decodeNumber,
      ),
    );
  }
}
