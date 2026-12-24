// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_value_response.dart';

/// Bucket is represented as a range, along with replacement values.
class const GooglePrivacyDlpV2BucketResponse({
  /// Upper bound of the range, exclusive; type must match min.
  required final pulumi.Input<GooglePrivacyDlpV2ValueResponse> max,

  /// Lower bound of the range, inclusive. Type should be the same as max if used.
  required final pulumi.Input<GooglePrivacyDlpV2ValueResponse> min,

  /// Replacement value for this bucket.
  required final pulumi.Input<GooglePrivacyDlpV2ValueResponse> replacementValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'max':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2ValueResponse,
            Map<String, dynamic>
          >(max, (value) => value.toMap()),
      'min':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2ValueResponse,
            Map<String, dynamic>
          >(min, (value) => value.toMap()),
      'replacementValue':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2ValueResponse,
            Map<String, dynamic>
          >(replacementValue, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeObjectInput(
        map['max'],
        GooglePrivacyDlpV2ValueResponse.fromMap,
      ),
      min: pulumi.decodeObjectInput(
        map['min'],
        GooglePrivacyDlpV2ValueResponse.fromMap,
      ),
      replacementValue: pulumi.decodeObjectInput(
        map['replacementValue'],
        GooglePrivacyDlpV2ValueResponse.fromMap,
      ),
    );
  }
}
