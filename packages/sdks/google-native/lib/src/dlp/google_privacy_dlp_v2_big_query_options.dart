// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_big_query_options_sample_method.dart';
import 'google_privacy_dlp_v2_big_query_table.dart';
import 'google_privacy_dlp_v2_field_id.dart';

/// Options defining BigQuery table and row identifiers.
class const GooglePrivacyDlpV2BigQueryOptions({
  /// References to fields excluded from scanning. This allows you to skip inspection of entire columns which you know have no findings. When inspecting a table, we recommend that you inspect all columns. Otherwise, findings might be affected because hints from excluded columns will not be used.
  final pulumi.Input<List<GooglePrivacyDlpV2FieldId>?>? excludedFields,

  /// Table fields that may uniquely identify a row within the table. When `actions.saveFindings.outputConfig.table` is specified, the values of columns specified here are available in the output table under `location.content_locations.record_location.record_key.id_values`. Nested fields such as `person.birthdate.year` are allowed.
  final pulumi.Input<List<GooglePrivacyDlpV2FieldId>?>? identifyingFields,

  /// Limit scanning only to these fields. When inspecting a table, we recommend that you inspect all columns. Otherwise, findings might be affected because hints from excluded columns will not be used.
  final pulumi.Input<List<GooglePrivacyDlpV2FieldId>?>? includedFields,

  /// Max number of rows to scan. If the table has more rows than this value, the rest of the rows are omitted. If not set, or if set to 0, all rows will be scanned. Only one of rows_limit and rows_limit_percent can be specified. Cannot be used in conjunction with TimespanConfig.
  final pulumi.Input<String?>? rowsLimit,

  /// Max percentage of rows to scan. The rest are omitted. The number of rows scanned is rounded down. Must be between 0 and 100, inclusively. Both 0 and 100 means no limit. Defaults to 0. Only one of rows_limit and rows_limit_percent can be specified. Cannot be used in conjunction with TimespanConfig.
  final pulumi.Input<int?>? rowsLimitPercent,
  final pulumi.Input<GooglePrivacyDlpV2BigQueryOptionsSampleMethod?>?
  sampleMethod,

  /// Complete BigQuery table reference.
  final pulumi.Input<GooglePrivacyDlpV2BigQueryTable?>? tableReference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<GooglePrivacyDlpV2FieldId>,
            List<Map<String, dynamic>>
          >(
            excludedFields,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2FieldId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'identifyingFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<GooglePrivacyDlpV2FieldId>,
            List<Map<String, dynamic>>
          >(
            identifyingFields,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2FieldId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includedFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<GooglePrivacyDlpV2FieldId>,
            List<Map<String, dynamic>>
          >(
            includedFields,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2FieldId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rowsLimit': ?rowsLimit,
      'rowsLimitPercent': ?rowsLimitPercent,
      'sampleMethod':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2BigQueryOptionsSampleMethod,
            String
          >(sampleMethod, (value) => value.wireValue),
      'tableReference':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2BigQueryTable,
            Map<String, dynamic>
          >(tableReference, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedFields: pulumi.decodeOptionalInput(
        map['excludedFields'],
        (value) =>
            pulumi.decodeObjectList(value, GooglePrivacyDlpV2FieldId.fromMap),
      ),
      identifyingFields: pulumi.decodeOptionalInput(
        map['identifyingFields'],
        (value) =>
            pulumi.decodeObjectList(value, GooglePrivacyDlpV2FieldId.fromMap),
      ),
      includedFields: pulumi.decodeOptionalInput(
        map['includedFields'],
        (value) =>
            pulumi.decodeObjectList(value, GooglePrivacyDlpV2FieldId.fromMap),
      ),
      rowsLimit: pulumi.decodeOptionalInput(
        map['rowsLimit'],
        pulumi.decodeString,
      ),
      rowsLimitPercent: pulumi.decodeOptionalInput(
        map['rowsLimitPercent'],
        pulumi.decodeInt,
      ),
      sampleMethod: pulumi.decodeEnumOptionalInput(
        map['sampleMethod'],
        GooglePrivacyDlpV2BigQueryOptionsSampleMethod.fromValue,
      ),
      tableReference: pulumi.decodeOptionalObjectInput(
        map['tableReference'],
        GooglePrivacyDlpV2BigQueryTable.fromMap,
      ),
    );
  }
}
