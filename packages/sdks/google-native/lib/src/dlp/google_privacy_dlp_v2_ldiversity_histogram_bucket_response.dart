// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_ldiversity_equivalence_class_response.dart';

/// Histogram of l-diversity equivalence class sensitive value frequencies.
class const GooglePrivacyDlpV2LDiversityHistogramBucketResponse({
  /// Total number of equivalence classes in this bucket.
  required final pulumi.Input<String> bucketSize,

  /// Total number of distinct equivalence classes in this bucket.
  required final pulumi.Input<String> bucketValueCount,

  /// Sample of equivalence classes in this bucket. The total number of classes returned per bucket is capped at 20.
  required final pulumi.Input<
    List<GooglePrivacyDlpV2LDiversityEquivalenceClassResponse>
  >
  bucketValues,

  /// Lower bound on the sensitive value frequencies of the equivalence classes in this bucket.
  required final pulumi.Input<String> sensitiveValueFrequencyLowerBound,

  /// Upper bound on the sensitive value frequencies of the equivalence classes in this bucket.
  required final pulumi.Input<String> sensitiveValueFrequencyUpperBound,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketSize': bucketSize,
      'bucketValueCount': bucketValueCount,
      'bucketValues':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2LDiversityEquivalenceClassResponse>,
            List<Map<String, dynamic>>
          >(
            bucketValues,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2LDiversityEquivalenceClassResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sensitiveValueFrequencyLowerBound': sensitiveValueFrequencyLowerBound,
      'sensitiveValueFrequencyUpperBound': sensitiveValueFrequencyUpperBound,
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
          GooglePrivacyDlpV2LDiversityEquivalenceClassResponse.fromMap,
        ),
      ),
      sensitiveValueFrequencyLowerBound: pulumi.decodeInput(
        map['sensitiveValueFrequencyLowerBound'],
        pulumi.decodeString,
      ),
      sensitiveValueFrequencyUpperBound: pulumi.decodeInput(
        map['sensitiveValueFrequencyUpperBound'],
        pulumi.decodeString,
      ),
    );
  }
}
