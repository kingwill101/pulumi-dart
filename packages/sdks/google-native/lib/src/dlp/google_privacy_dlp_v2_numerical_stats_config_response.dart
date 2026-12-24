// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_field_id_response.dart';

/// Compute numerical stats over an individual column, including min, max, and quantiles.
class const GooglePrivacyDlpV2NumericalStatsConfigResponse({
  /// Field to compute numerical stats on. Supported types are integer, float, date, datetime, timestamp, time.
  required final pulumi.Input<GooglePrivacyDlpV2FieldIdResponse> field,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'field':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2FieldIdResponse,
            Map<String, dynamic>
          >(field, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeObjectInput(
        map['field'],
        GooglePrivacyDlpV2FieldIdResponse.fromMap,
      ),
    );
  }
}
