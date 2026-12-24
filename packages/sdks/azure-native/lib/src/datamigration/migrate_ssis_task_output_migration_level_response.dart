// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reportable_exception_response.dart';

class const MigrateSsisTaskOutputMigrationLevelResponse({
  /// Migration end time
  required final pulumi.Input<String> endedOn,

  /// Migration exceptions and warnings.
  required final pulumi.Input<List<ReportableExceptionResponse>>
  exceptionsAndWarnings,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Migration progress message
  required final pulumi.Input<String> message,

  /// Result type
  /// Expected value is 'MigrationLevelOutput'.
  required final pulumi.Input<String> resultType,

  /// Source server brand version
  required final pulumi.Input<String> sourceServerBrandVersion,

  /// Source server version
  required final pulumi.Input<String> sourceServerVersion,

  /// Stage of SSIS migration.
  required final pulumi.Input<String> stage,

  /// Migration start time
  required final pulumi.Input<String> startedOn,

  /// Current status of migration
  required final pulumi.Input<String> status,

  /// Target server brand version
  required final pulumi.Input<String> targetServerBrandVersion,

  /// Target server version
  required final pulumi.Input<String> targetServerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'sourceServerBrandVersion': sourceServerBrandVersion,
      'sourceServerVersion': sourceServerVersion,
      'stage': stage,
      'startedOn': startedOn,
      'status': status,
      'targetServerBrandVersion': targetServerBrandVersion,
      'targetServerVersion': targetServerVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endedOn: pulumi.decodeInput(map['endedOn'], pulumi.decodeString),
      exceptionsAndWarnings: pulumi.decodeInput(
        map['exceptionsAndWarnings'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
      sourceServerBrandVersion: pulumi.decodeInput(
        map['sourceServerBrandVersion'],
        pulumi.decodeString,
      ),
      sourceServerVersion: pulumi.decodeInput(
        map['sourceServerVersion'],
        pulumi.decodeString,
      ),
      stage: pulumi.decodeInput(map['stage'], pulumi.decodeString),
      startedOn: pulumi.decodeInput(map['startedOn'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      targetServerBrandVersion: pulumi.decodeInput(
        map['targetServerBrandVersion'],
        pulumi.decodeString,
      ),
      targetServerVersion: pulumi.decodeInput(
        map['targetServerVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
