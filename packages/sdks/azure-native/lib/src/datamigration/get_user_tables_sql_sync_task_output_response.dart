// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_table_response.dart';
import 'reportable_exception_response.dart';

/// Output of the task that collects user tables for the given list of databases
class const GetUserTablesSqlSyncTaskOutputResponse({
  /// Mapping from database name to list of source tables
  required final pulumi.Input<Map<String, List<DatabaseTableResponse>>>
  databasesToSourceTables,

  /// Mapping from database name to list of target tables
  required final pulumi.Input<Map<String, List<DatabaseTableResponse>>>
  databasesToTargetTables,

  /// Mapping from database name to list of validation errors
  required final pulumi.Input<Map<String, List<String>>> tableValidationErrors,

  /// Validation errors
  required final pulumi.Input<List<ReportableExceptionResponse>>
  validationErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databasesToSourceTables':
          pulumi.Input.mapInputValue<
            Map<String, List<DatabaseTableResponse>>,
            Map<String, List<Map<String, dynamic>>>
          >(
            databasesToSourceTables,
            (value) =>
                pulumi.Input.encodeMapValues<
                  List<DatabaseTableResponse>,
                  List<Map<String, dynamic>>
                >(
                  value,
                  (value) =>
                      pulumi.Input.encodeList<
                        DatabaseTableResponse,
                        Map<String, dynamic>
                      >(value, (value) => value.toMap()),
                ),
          ),
      'databasesToTargetTables':
          pulumi.Input.mapInputValue<
            Map<String, List<DatabaseTableResponse>>,
            Map<String, List<Map<String, dynamic>>>
          >(
            databasesToTargetTables,
            (value) =>
                pulumi.Input.encodeMapValues<
                  List<DatabaseTableResponse>,
                  List<Map<String, dynamic>>
                >(
                  value,
                  (value) =>
                      pulumi.Input.encodeList<
                        DatabaseTableResponse,
                        Map<String, dynamic>
                      >(value, (value) => value.toMap()),
                ),
          ),
      'tableValidationErrors': tableValidationErrors,
      'validationErrors':
          pulumi.Input.mapInputValue<
            List<ReportableExceptionResponse>,
            List<Map<String, dynamic>>
          >(
            validationErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ReportableExceptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databasesToSourceTables: pulumi.decodeInput(
        map['databasesToSourceTables'],
        (value) => pulumi.decodeMap(
          value,
          (value) =>
              pulumi.decodeObjectList(value, DatabaseTableResponse.fromMap),
        ),
      ),
      databasesToTargetTables: pulumi.decodeInput(
        map['databasesToTargetTables'],
        (value) => pulumi.decodeMap(
          value,
          (value) =>
              pulumi.decodeObjectList(value, DatabaseTableResponse.fromMap),
        ),
      ),
      tableValidationErrors: pulumi.decodeInput(
        map['tableValidationErrors'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      validationErrors: pulumi.decodeInput(
        map['validationErrors'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
    );
  }
}
