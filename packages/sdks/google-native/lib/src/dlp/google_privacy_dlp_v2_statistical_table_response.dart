// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_big_query_table_response.dart';
import 'google_privacy_dlp_v2_field_id_response.dart';
import 'google_privacy_dlp_v2_quasi_identifier_field_response.dart';

/// An auxiliary table containing statistical information on the relative frequency of different quasi-identifiers values. It has one or several quasi-identifiers columns, and one column that indicates the relative frequency of each quasi-identifier tuple. If a tuple is present in the data but not in the auxiliary table, the corresponding relative frequency is assumed to be zero (and thus, the tuple is highly reidentifiable).
class const GooglePrivacyDlpV2StatisticalTableResponse({
  /// Quasi-identifier columns.
  required final pulumi.Input<
    List<GooglePrivacyDlpV2QuasiIdentifierFieldResponse>
  >
  quasiIds,

  /// The relative frequency column must contain a floating-point number between 0 and 1 (inclusive). Null values are assumed to be zero.
  required final pulumi.Input<GooglePrivacyDlpV2FieldIdResponse>
  relativeFrequency,

  /// Auxiliary table location.
  required final pulumi.Input<GooglePrivacyDlpV2BigQueryTableResponse> table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'quasiIds':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2QuasiIdentifierFieldResponse>,
            List<Map<String, dynamic>>
          >(
            quasiIds,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2QuasiIdentifierFieldResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'relativeFrequency':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2FieldIdResponse,
            Map<String, dynamic>
          >(relativeFrequency, (value) => value.toMap()),
      'table':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2BigQueryTableResponse,
            Map<String, dynamic>
          >(table, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      quasiIds: pulumi.decodeInput(
        map['quasiIds'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2QuasiIdentifierFieldResponse.fromMap,
        ),
      ),
      relativeFrequency: pulumi.decodeObjectInput(
        map['relativeFrequency'],
        GooglePrivacyDlpV2FieldIdResponse.fromMap,
      ),
      table: pulumi.decodeObjectInput(
        map['table'],
        GooglePrivacyDlpV2BigQueryTableResponse.fromMap,
      ),
    );
  }
}
