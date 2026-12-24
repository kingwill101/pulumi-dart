// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_big_query_table_response.dart';
import 'google_privacy_dlp_v2_field_id_response.dart';

/// Message defining a field of a BigQuery table.
class const GooglePrivacyDlpV2BigQueryFieldResponse({
  /// Designated field in the BigQuery table.
  required final pulumi.Input<GooglePrivacyDlpV2FieldIdResponse> field,

  /// Source table of the field.
  required final pulumi.Input<GooglePrivacyDlpV2BigQueryTableResponse> table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'field':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2FieldIdResponse,
            Map<String, dynamic>
          >(field, (value) => value.toMap()),
      'table':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2BigQueryTableResponse,
            Map<String, dynamic>
          >(table, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeObjectInput(
        map['field'],
        GooglePrivacyDlpV2FieldIdResponse.fromMap,
      ),
      table: pulumi.decodeObjectInput(
        map['table'],
        GooglePrivacyDlpV2BigQueryTableResponse.fromMap,
      ),
    );
  }
}
