// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_big_query_table.dart';
import 'google_privacy_dlp_v2_field_id.dart';

/// Message defining a field of a BigQuery table.
class const GooglePrivacyDlpV2BigQueryField({
  /// Designated field in the BigQuery table.
  final pulumi.Input<GooglePrivacyDlpV2FieldId?>? field,

  /// Source table of the field.
  final pulumi.Input<GooglePrivacyDlpV2BigQueryTable?>? table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'field':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2FieldId,
            Map<String, dynamic>
          >(field, (value) => value.toMap()),
      'table':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2BigQueryTable,
            Map<String, dynamic>
          >(table, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeOptionalObjectInput(
        map['field'],
        GooglePrivacyDlpV2FieldId.fromMap,
      ),
      table: pulumi.decodeOptionalObjectInput(
        map['table'],
        GooglePrivacyDlpV2BigQueryTable.fromMap,
      ),
    );
  }
}
