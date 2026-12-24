// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_ldiversity_histogram_bucket_response.dart';

/// Result of the l-diversity computation.
class const GooglePrivacyDlpV2LDiversityResultResponse({
  /// Histogram of l-diversity equivalence class sensitive value frequencies.
  required final pulumi.Input<
    List<GooglePrivacyDlpV2LDiversityHistogramBucketResponse>
  >
  sensitiveValueFrequencyHistogramBuckets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sensitiveValueFrequencyHistogramBuckets':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2LDiversityHistogramBucketResponse>,
            List<Map<String, dynamic>>
          >(
            sensitiveValueFrequencyHistogramBuckets,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2LDiversityHistogramBucketResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sensitiveValueFrequencyHistogramBuckets: pulumi.decodeInput(
        map['sensitiveValueFrequencyHistogramBuckets'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2LDiversityHistogramBucketResponse.fromMap,
        ),
      ),
    );
  }
}
