// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reportable_exception_response.dart';

/// Output for command that completes sync migration for a database.
class const MigrateSyncCompleteCommandOutputResponse({
  /// List of errors that happened during the command execution
  required final pulumi.Input<List<ReportableExceptionResponse>> errors,

  /// Result identifier
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errors':
          pulumi.Input.mapInputValue<
            List<ReportableExceptionResponse>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  ReportableExceptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errors: pulumi.decodeInput(
        map['errors'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
