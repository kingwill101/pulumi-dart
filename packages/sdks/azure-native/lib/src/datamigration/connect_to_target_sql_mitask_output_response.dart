// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reportable_exception_response.dart';

/// Output for the task that validates connection to Azure SQL Database Managed Instance.
class const ConnectToTargetSqlMITaskOutputResponse({
  /// List of agent jobs on the target server.
  required final pulumi.Input<List<String>> agentJobs,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// List of logins on the target server.
  required final pulumi.Input<List<String>> logins,

  /// Target server brand version
  required final pulumi.Input<String> targetServerBrandVersion,

  /// Target server version
  required final pulumi.Input<String> targetServerVersion,

  /// Validation errors
  required final pulumi.Input<List<ReportableExceptionResponse>>
  validationErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentJobs': agentJobs,
      'id': id,
      'logins': logins,
      'targetServerBrandVersion': targetServerBrandVersion,
      'targetServerVersion': targetServerVersion,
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
      agentJobs: pulumi.decodeInput(
        map['agentJobs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      logins: pulumi.decodeInput(
        map['logins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetServerBrandVersion: pulumi.decodeInput(
        map['targetServerBrandVersion'],
        pulumi.decodeString,
      ),
      targetServerVersion: pulumi.decodeInput(
        map['targetServerVersion'],
        pulumi.decodeString,
      ),
      validationErrors: pulumi.decodeInput(
        map['validationErrors'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
    );
  }
}
