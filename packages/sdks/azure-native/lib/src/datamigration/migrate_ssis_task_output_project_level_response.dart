// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reportable_exception_response.dart';

class const MigrateSsisTaskOutputProjectLevelResponse({
  /// Migration end time
  required final pulumi.Input<String> endedOn,

  /// Migration exceptions and warnings
  required final pulumi.Input<List<ReportableExceptionResponse>>
  exceptionsAndWarnings,

  /// Name of the folder
  required final pulumi.Input<String> folderName,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Migration progress message
  required final pulumi.Input<String> message,

  /// Name of the project
  required final pulumi.Input<String> projectName,

  /// Result type
  /// Expected value is 'SsisProjectLevelOutput'.
  required final pulumi.Input<String> resultType,

  /// Stage of SSIS migration.
  required final pulumi.Input<String> stage,

  /// Migration start time
  required final pulumi.Input<String> startedOn,

  /// Current state of migration
  required final pulumi.Input<String> state,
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
      'folderName': folderName,
      'id': id,
      'message': message,
      'projectName': projectName,
      'resultType': resultType,
      'stage': stage,
      'startedOn': startedOn,
      'state': state,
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
      folderName: pulumi.decodeInput(map['folderName'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
      stage: pulumi.decodeInput(map['stage'], pulumi.decodeString),
      startedOn: pulumi.decodeInput(map['startedOn'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
