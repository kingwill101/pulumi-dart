// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_kanonymity_histogram_bucket_response.dart';

/// Result of the k-anonymity computation.
class const GooglePrivacyDlpV2KAnonymityResultResponse({
  /// Histogram of k-anonymity equivalence classes.
  required final pulumi.Input<
    List<GooglePrivacyDlpV2KAnonymityHistogramBucketResponse>
  >
  equivalenceClassHistogramBuckets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'equivalenceClassHistogramBuckets':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2KAnonymityHistogramBucketResponse>,
            List<Map<String, dynamic>>
          >(
            equivalenceClassHistogramBuckets,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2KAnonymityHistogramBucketResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      equivalenceClassHistogramBuckets: pulumi.decodeInput(
        map['equivalenceClassHistogramBuckets'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2KAnonymityHistogramBucketResponse.fromMap,
        ),
      ),
    );
  }
}
