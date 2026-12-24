// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reportable_exception_response.dart';

/// Task level output for the task that validates connection to SQL Server and also validates source server requirements
class const ConnectToSourceSqlServerTaskOutputTaskLevelResponse({
  /// Source agent jobs as a map from agent job name to id.
  required final pulumi.Input<Map<String, String>> agentJobs,

  /// Mapping from database name to TDE certificate name, if applicable
  required final pulumi.Input<Map<String, String>>
  databaseTdeCertificateMapping,

  /// Source databases as a map from database name to database id
  required final pulumi.Input<Map<String, String>> databases,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Source logins as a map from login name to login id.
  required final pulumi.Input<Map<String, String>> logins,

  /// Type of result - database level or task level
  /// Expected value is 'TaskLevelOutput'.
  required final pulumi.Input<String> resultType,

  /// Source server brand version
  required final pulumi.Input<String> sourceServerBrandVersion,

  /// Source server version
  required final pulumi.Input<String> sourceServerVersion,

  /// Validation errors
  required final pulumi.Input<List<ReportableExceptionResponse>>
  validationErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentJobs': agentJobs,
      'databaseTdeCertificateMapping': databaseTdeCertificateMapping,
      'databases': databases,
      'id': id,
      'logins': logins,
      'resultType': resultType,
      'sourceServerBrandVersion': sourceServerBrandVersion,
      'sourceServerVersion': sourceServerVersion,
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
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      databaseTdeCertificateMapping: pulumi.decodeInput(
        map['databaseTdeCertificateMapping'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      databases: pulumi.decodeInput(
        map['databases'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      logins: pulumi.decodeInput(
        map['logins'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
      sourceServerBrandVersion: pulumi.decodeInput(
        map['sourceServerBrandVersion'],
        pulumi.decodeString,
      ),
      sourceServerVersion: pulumi.decodeInput(
        map['sourceServerVersion'],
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
