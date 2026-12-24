// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_kanonymity_equivalence_class_response.dart';

/// Histogram of k-anonymity equivalence classes.
class const GooglePrivacyDlpV2KAnonymityHistogramBucketResponse({
  /// Total number of equivalence classes in this bucket.
  required final pulumi.Input<String> bucketSize,

  /// Total number of distinct equivalence classes in this bucket.
  required final pulumi.Input<String> bucketValueCount,

  /// Sample of equivalence classes in this bucket. The total number of classes returned per bucket is capped at 20.
  required final pulumi.Input<
    List<GooglePrivacyDlpV2KAnonymityEquivalenceClassResponse>
  >
  bucketValues,

  /// Lower bound on the size of the equivalence classes in this bucket.
  required final pulumi.Input<String> equivalenceClassSizeLowerBound,

  /// Upper bound on the size of the equivalence classes in this bucket.
  required final pulumi.Input<String> equivalenceClassSizeUpperBound,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketSize': bucketSize,
      'bucketValueCount': bucketValueCount,
      'bucketValues':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2KAnonymityEquivalenceClassResponse>,
            List<Map<String, dynamic>>
          >(
            bucketValues,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2KAnonymityEquivalenceClassResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'equivalenceClassSizeLowerBound': equivalenceClassSizeLowerBound,
      'equivalenceClassSizeUpperBound': equivalenceClassSizeUpperBound,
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
          GooglePrivacyDlpV2KAnonymityEquivalenceClassResponse.fromMap,
        ),
      ),
      equivalenceClassSizeLowerBound: pulumi.decodeInput(
        map['equivalenceClassSizeLowerBound'],
        pulumi.decodeString,
      ),
      equivalenceClassSizeUpperBound: pulumi.decodeInput(
        map['equivalenceClassSizeUpperBound'],
        pulumi.decodeString,
      ),
    );
  }
}
