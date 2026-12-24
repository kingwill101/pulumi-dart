// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reportable_exception_response.dart';

class const MigrateSqlServerSqlMITaskOutputAgentJobLevelResponse({
  /// Migration end time
  required final pulumi.Input<String> endedOn,

  /// Migration errors and warnings per job
  required final pulumi.Input<List<ReportableExceptionResponse>>
  exceptionsAndWarnings,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// The state of the original Agent Job.
  required final pulumi.Input<bool> isEnabled,

  /// Migration progress message
  required final pulumi.Input<String> message,

  /// Agent Job name.
  required final pulumi.Input<String> name,

  /// Result type
  /// Expected value is 'AgentJobLevelOutput'.
  required final pulumi.Input<String> resultType,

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
      'id': id,
      'isEnabled': isEnabled,
      'message': message,
      'name': name,
      'resultType': resultType,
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
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
      startedOn: pulumi.decodeInput(map['startedOn'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
