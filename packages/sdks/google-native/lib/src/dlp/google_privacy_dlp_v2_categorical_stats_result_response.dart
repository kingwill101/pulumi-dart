// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_categorical_stats_histogram_bucket_response.dart';

/// Result of the categorical stats computation.
class const GooglePrivacyDlpV2CategoricalStatsResultResponse({
  /// Histogram of value frequencies in the column.
  required final pulumi.Input<
    List<GooglePrivacyDlpV2CategoricalStatsHistogramBucketResponse>
  >
  valueFrequencyHistogramBuckets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'valueFrequencyHistogramBuckets':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2CategoricalStatsHistogramBucketResponse>,
            List<Map<String, dynamic>>
          >(
            valueFrequencyHistogramBuckets,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2CategoricalStatsHistogramBucketResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      valueFrequencyHistogramBuckets: pulumi.decodeInput(
        map['valueFrequencyHistogramBuckets'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2CategoricalStatsHistogramBucketResponse.fromMap,
        ),
      ),
    );
  }
}
