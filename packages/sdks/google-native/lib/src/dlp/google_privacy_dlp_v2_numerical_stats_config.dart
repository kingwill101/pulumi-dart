// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_field_id.dart';

/// Compute numerical stats over an individual column, including min, max, and quantiles.
class const GooglePrivacyDlpV2NumericalStatsConfig({
  /// Field to compute numerical stats on. Supported types are integer, float, date, datetime, timestamp, time.
  final pulumi.Input<GooglePrivacyDlpV2FieldId?>? field,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'field':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2FieldId,
            Map<String, dynamic>
          >(field, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeOptionalObjectInput(
        map['field'],
        GooglePrivacyDlpV2FieldId.fromMap,
      ),
    );
  }
}
