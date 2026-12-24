// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_value_frequency_response.dart';

/// Histogram of value frequencies in the column.
class const GooglePrivacyDlpV2CategoricalStatsHistogramBucketResponse({
  /// Total number of values in this bucket.
  required final pulumi.Input<String> bucketSize,

  /// Total number of distinct values in this bucket.
  required final pulumi.Input<String> bucketValueCount,

  /// Sample of value frequencies in this bucket. The total number of values returned per bucket is capped at 20.
  required final pulumi.Input<List<GooglePrivacyDlpV2ValueFrequencyResponse>>
  bucketValues,

  /// Lower bound on the value frequency of the values in this bucket.
  required final pulumi.Input<String> valueFrequencyLowerBound,

  /// Upper bound on the value frequency of the values in this bucket.
  required final pulumi.Input<String> valueFrequencyUpperBound,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketSize': bucketSize,
      'bucketValueCount': bucketValueCount,
      'bucketValues':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2ValueFrequencyResponse>,
            List<Map<String, dynamic>>
          >(
            bucketValues,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2ValueFrequencyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'valueFrequencyLowerBound': valueFrequencyLowerBound,
      'valueFrequencyUpperBound': valueFrequencyUpperBound,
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
          GooglePrivacyDlpV2ValueFrequencyResponse.fromMap,
        ),
      ),
      valueFrequencyLowerBound: pulumi.decodeInput(
        map['valueFrequencyLowerBound'],
        pulumi.decodeString,
      ),
      valueFrequencyUpperBound: pulumi.decodeInput(
        map['valueFrequencyUpperBound'],
        pulumi.decodeString,
      ),
    );
  }
}
