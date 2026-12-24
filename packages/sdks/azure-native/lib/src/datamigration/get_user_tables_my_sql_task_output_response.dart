// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_table_response.dart';
import 'reportable_exception_response.dart';

/// Output of the task that collects user tables for the given list of databases
class const GetUserTablesMySqlTaskOutputResponse({
  /// Mapping from database name to list of tables
  required final pulumi.Input<Map<String, List<DatabaseTableResponse>>>
  databasesToTables,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Validation errors
  required final pulumi.Input<List<ReportableExceptionResponse>>
  validationErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databasesToTables':
          pulumi.Input.mapInputValue<
            Map<String, List<DatabaseTableResponse>>,
            Map<String, List<Map<String, dynamic>>>
          >(
            databasesToTables,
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
      'id': id,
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
      databasesToTables: pulumi.decodeInput(
        map['databasesToTables'],
        (value) => pulumi.decodeMap(
          value,
          (value) =>
              pulumi.decodeObjectList(value, DatabaseTableResponse.fromMap),
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      validationErrors: pulumi.decodeInput(
        map['validationErrors'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
    );
  }
}
