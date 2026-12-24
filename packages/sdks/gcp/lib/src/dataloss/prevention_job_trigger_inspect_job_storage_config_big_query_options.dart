// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_job_trigger_inspect_job_storage_config_big_query_options_excluded_field.dart';
import 'prevention_job_trigger_inspect_job_storage_config_big_query_options_identifying_field.dart';
import 'prevention_job_trigger_inspect_job_storage_config_big_query_options_included_field.dart';
import 'prevention_job_trigger_inspect_job_storage_config_big_query_options_table_reference.dart';

class const PreventionJobTriggerInspectJobStorageConfigBigQueryOptions({
  /// References to fields excluded from scanning.
  /// This allows you to skip inspection of entire columns which you know have no findings.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      PreventionJobTriggerInspectJobStorageConfigBigQueryOptionsExcludedField
    >?
  >?
  excludedFields,

  /// Specifies the BigQuery fields that will be returned with findings.
  /// If not specified, no identifying fields will be returned for findings.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      PreventionJobTriggerInspectJobStorageConfigBigQueryOptionsIdentifyingField
    >?
  >?
  identifyingFields,

  /// Limit scanning only to these fields.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      PreventionJobTriggerInspectJobStorageConfigBigQueryOptionsIncludedField
    >?
  >?
  includedFields,

  /// Max number of rows to scan. If the table has more rows than this value, the rest of the rows are omitted.
  /// If not set, or if set to 0, all rows will be scanned. Only one of rowsLimit and rowsLimitPercent can be
  /// specified. Cannot be used in conjunction with TimespanConfig.
  final pulumi.Input<int?>? rowsLimit,

  /// Max percentage of rows to scan. The rest are omitted. The number of rows scanned is rounded down.
  /// Must be between 0 and 100, inclusively. Both 0 and 100 means no limit. Defaults to 0. Only one of
  /// rowsLimit and rowsLimitPercent can be specified. Cannot be used in conjunction with TimespanConfig.
  final pulumi.Input<int?>? rowsLimitPercent,

  /// How to sample rows if not all rows are scanned. Meaningful only when used in conjunction with either
  /// rowsLimit or rowsLimitPercent. If not specified, rows are scanned in the order BigQuery reads them.
  /// If TimespanConfig is set, set this to an empty string to avoid using the default value.
  /// Default value is `TOP`.
  /// Possible values are: `TOP`, `RANDOM_START`.
  final pulumi.Input<String?>? sampleMethod,

  /// Set of files to scan.
  /// Structure is documented below.
  required final pulumi.Input<
    PreventionJobTriggerInspectJobStorageConfigBigQueryOptionsTableReference
  >
  tableReference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PreventionJobTriggerInspectJobStorageConfigBigQueryOptionsExcludedField
            >,
            List<Map<String, dynamic>>
          >(
            excludedFields,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionJobTriggerInspectJobStorageConfigBigQueryOptionsExcludedField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'identifyingFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PreventionJobTriggerInspectJobStorageConfigBigQueryOptionsIdentifyingField
            >,
            List<Map<String, dynamic>>
          >(
            identifyingFields,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionJobTriggerInspectJobStorageConfigBigQueryOptionsIdentifyingField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includedFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PreventionJobTriggerInspectJobStorageConfigBigQueryOptionsIncludedField
            >,
            List<Map<String, dynamic>>
          >(
            includedFields,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionJobTriggerInspectJobStorageConfigBigQueryOptionsIncludedField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rowsLimit': ?rowsLimit,
      'rowsLimitPercent': ?rowsLimitPercent,
      'sampleMethod': ?sampleMethod,
      'tableReference':
          pulumi.Input.mapInputValue<
            PreventionJobTriggerInspectJobStorageConfigBigQueryOptionsTableReference,
            Map<String, dynamic>
          >(tableReference, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedFields: pulumi.decodeOptionalInput(
        map['excludedFields'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionJobTriggerInspectJobStorageConfigBigQueryOptionsExcludedField
              .fromMap,
        ),
      ),
      identifyingFields: pulumi.decodeOptionalInput(
        map['identifyingFields'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionJobTriggerInspectJobStorageConfigBigQueryOptionsIdentifyingField
              .fromMap,
        ),
      ),
      includedFields: pulumi.decodeOptionalInput(
        map['includedFields'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionJobTriggerInspectJobStorageConfigBigQueryOptionsIncludedField
              .fromMap,
        ),
      ),
      rowsLimit: pulumi.decodeOptionalInput(map['rowsLimit'], pulumi.decodeInt),
      rowsLimitPercent: pulumi.decodeOptionalInput(
        map['rowsLimitPercent'],
        pulumi.decodeInt,
      ),
      sampleMethod: pulumi.decodeOptionalInput(
        map['sampleMethod'],
        pulumi.decodeString,
      ),
      tableReference: pulumi.decodeObjectInput(
        map['tableReference'],
        PreventionJobTriggerInspectJobStorageConfigBigQueryOptionsTableReference
            .fromMap,
      ),
    );
  }
}
