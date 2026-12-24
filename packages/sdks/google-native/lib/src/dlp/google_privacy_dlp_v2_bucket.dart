// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_value.dart';

/// Bucket is represented as a range, along with replacement values.
class const GooglePrivacyDlpV2Bucket({
  /// Upper bound of the range, exclusive; type must match min.
  final pulumi.Input<GooglePrivacyDlpV2Value?>? max,

  /// Lower bound of the range, inclusive. Type should be the same as max if used.
  final pulumi.Input<GooglePrivacyDlpV2Value?>? min,

  /// Replacement value for this bucket.
  required final pulumi.Input<GooglePrivacyDlpV2Value> replacementValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'max':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2Value,
            Map<String, dynamic>
          >(max, (value) => value.toMap()),
      'min':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2Value,
            Map<String, dynamic>
          >(min, (value) => value.toMap()),
      'replacementValue':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2Value,
            Map<String, dynamic>
          >(replacementValue, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeOptionalObjectInput(
        map['max'],
        GooglePrivacyDlpV2Value.fromMap,
      ),
      min: pulumi.decodeOptionalObjectInput(
        map['min'],
        GooglePrivacyDlpV2Value.fromMap,
      ),
      replacementValue: pulumi.decodeObjectInput(
        map['replacementValue'],
        GooglePrivacyDlpV2Value.fromMap,
      ),
    );
  }
}
