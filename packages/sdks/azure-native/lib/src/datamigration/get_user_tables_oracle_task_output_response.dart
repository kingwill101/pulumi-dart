// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_table_response.dart';
import 'reportable_exception_response.dart';

/// Output for the task that gets the list of tables contained within a provided list of Oracle schemas.
class const GetUserTablesOracleTaskOutputResponse({
  /// The schema this result is for
  required final pulumi.Input<String> schemaName,

  /// List of valid tables found for this schema
  required final pulumi.Input<List<DatabaseTableResponse>> tables,

  /// Validation errors associated with the task
  required final pulumi.Input<List<ReportableExceptionResponse>>
  validationErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schemaName': schemaName,
      'tables':
          pulumi.Input.mapInputValue<
            List<DatabaseTableResponse>,
            List<Map<String, dynamic>>
          >(
            tables,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseTableResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      schemaName: pulumi.decodeInput(map['schemaName'], pulumi.decodeString),
      tables: pulumi.decodeInput(
        map['tables'],
        (value) =>
            pulumi.decodeObjectList(value, DatabaseTableResponse.fromMap),
      ),
      validationErrors: pulumi.decodeInput(
        map['validationErrors'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
    );
  }
}
