// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reportable_exception_response.dart';

class const MigrateSqlServerSqlMITaskOutputLoginLevelResponse({
  /// Login migration end time
  required final pulumi.Input<String> endedOn,

  /// Login migration errors and warnings per login
  required final pulumi.Input<List<ReportableExceptionResponse>>
  exceptionsAndWarnings,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Login name.
  required final pulumi.Input<String> loginName,

  /// Login migration progress message
  required final pulumi.Input<String> message,

  /// Result type
  /// Expected value is 'LoginLevelOutput'.
  required final pulumi.Input<String> resultType,

  /// Current stage of login
  required final pulumi.Input<String> stage,

  /// Login migration start time
  required final pulumi.Input<String> startedOn,

  /// Current state of login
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
      'loginName': loginName,
      'message': message,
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
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      loginName: pulumi.decodeInput(map['loginName'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
      stage: pulumi.decodeInput(map['stage'], pulumi.decodeString),
      startedOn: pulumi.decodeInput(map['startedOn'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
