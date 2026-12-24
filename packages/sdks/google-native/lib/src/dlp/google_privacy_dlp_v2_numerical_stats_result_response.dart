// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_value_response.dart';

/// Result of the numerical stats computation.
class const GooglePrivacyDlpV2NumericalStatsResultResponse({
  /// Maximum value appearing in the column.
  required final pulumi.Input<GooglePrivacyDlpV2ValueResponse> maxValue,

  /// Minimum value appearing in the column.
  required final pulumi.Input<GooglePrivacyDlpV2ValueResponse> minValue,

  /// List of 99 values that partition the set of field values into 100 equal sized buckets.
  required final pulumi.Input<List<GooglePrivacyDlpV2ValueResponse>>
  quantileValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxValue':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2ValueResponse,
            Map<String, dynamic>
          >(maxValue, (value) => value.toMap()),
      'minValue':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2ValueResponse,
            Map<String, dynamic>
          >(minValue, (value) => value.toMap()),
      'quantileValues':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2ValueResponse>,
            List<Map<String, dynamic>>
          >(
            quantileValues,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2ValueResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxValue: pulumi.decodeObjectInput(
        map['maxValue'],
        GooglePrivacyDlpV2ValueResponse.fromMap,
      ),
      minValue: pulumi.decodeObjectInput(
        map['minValue'],
        GooglePrivacyDlpV2ValueResponse.fromMap,
      ),
      quantileValues: pulumi.decodeInput(
        map['quantileValues'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2ValueResponse.fromMap,
        ),
      ),
    );
  }
}
