// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reportable_exception_response.dart';

class const MigrateSqlServerSqlMITaskOutputDatabaseLevelResponse({
  /// Name of the database
  required final pulumi.Input<String> databaseName,

  /// Migration end time
  required final pulumi.Input<String> endedOn,

  /// Migration exceptions and warnings
  required final pulumi.Input<List<ReportableExceptionResponse>>
  exceptionsAndWarnings,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Migration progress message
  required final pulumi.Input<String> message,

  /// Result type
  /// Expected value is 'DatabaseLevelOutput'.
  required final pulumi.Input<String> resultType,

  /// Size of the database in megabytes
  required final pulumi.Input<double> sizeMB,

  /// Current stage of migration
  required final pulumi.Input<String> stage,

  /// Migration start time
  required final pulumi.Input<String> startedOn,

  /// Current state of migration
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'endedOn': endedOn,
      'exceptionsAndWarnings':
          pulumi.Input.mapInputValue<
            List<ReportableExceptionResponse>,
            List<Map<String, dynamic>>
          >(
            exceptionsAndWarnings,
            (value) =>
                pulumi.Input.encodeList<
                  ReportableExceptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'message': message,
      'resultType': resultType,
      'sizeMB': sizeMB,
      'stage': stage,
      'startedOn': startedOn,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      endedOn: pulumi.decodeInput(map['endedOn'], pulumi.decodeString),
      exceptionsAndWarnings: pulumi.decodeInput(
        map['exceptionsAndWarnings'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
      sizeMB: pulumi.decodeInput(map['sizeMB'], pulumi.decodeNumber),
      stage: pulumi.decodeInput(map['stage'], pulumi.decodeString),
      startedOn: pulumi.decodeInput(map['startedOn'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
