// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'orphaned_user_info_response.dart';
import 'reportable_exception_response.dart';
import 'start_migration_scenario_server_role_result_response.dart';

class const MigrateSqlServerSqlMITaskOutputMigrationLevelResponse({
  /// Selected agent jobs as a map from name to id
  required final pulumi.Input<Map<String, String>> agentJobs,

  /// Selected databases as a map from database name to database id
  required final pulumi.Input<Map<String, String>> databases,

  /// Migration end time
  required final pulumi.Input<String> endedOn,

  /// Migration exceptions and warnings.
  required final pulumi.Input<List<ReportableExceptionResponse>>
  exceptionsAndWarnings,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Selected logins as a map from name to id
  required final pulumi.Input<Map<String, String>> logins,

  /// Migration progress message
  required final pulumi.Input<String> message,

  /// List of orphaned users.
  required final pulumi.Input<List<OrphanedUserInfoResponse>> orphanedUsersInfo,

  /// Result type
  /// Expected value is 'MigrationLevelOutput'.
  required final pulumi.Input<String> resultType,

  /// Map of server role migration results.
  required final pulumi.Input<
    Map<String, StartMigrationScenarioServerRoleResultResponse>
  >
  serverRoleResults,

  /// Source server brand version
  required final pulumi.Input<String> sourceServerBrandVersion,

  /// Source server version
  required final pulumi.Input<String> sourceServerVersion,

  /// Migration start time
  required final pulumi.Input<String> startedOn,

  /// Current state of migration
  required final pulumi.Input<String> state,

  /// Current status of migration
  required final pulumi.Input<String> status,

  /// Target server brand version
  required final pulumi.Input<String> targetServerBrandVersion,

  /// Target server version
  required final pulumi.Input<String> targetServerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentJobs': agentJobs,
      'databases': databases,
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
      'logins': logins,
      'message': message,
      'orphanedUsersInfo':
          pulumi.Input.mapInputValue<
            List<OrphanedUserInfoResponse>,
            List<Map<String, dynamic>>
          >(
            orphanedUsersInfo,
            (value) =>
                pulumi.Input.encodeList<
                  OrphanedUserInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resultType': resultType,
      'serverRoleResults':
          pulumi.Input.mapInputValue<
            Map<String, StartMigrationScenarioServerRoleResultResponse>,
            Map<String, Map<String, dynamic>>
          >(
            serverRoleResults,
            (value) =>
                pulumi.Input.encodeMapValues<
                  StartMigrationScenarioServerRoleResultResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceServerBrandVersion': sourceServerBrandVersion,
      'sourceServerVersion': sourceServerVersion,
      'startedOn': startedOn,
      'state': state,
      'status': status,
      'targetServerBrandVersion': targetServerBrandVersion,
      'targetServerVersion': targetServerVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentJobs: pulumi.decodeInput(
        map['agentJobs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      databases: pulumi.decodeInput(
        map['databases'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      endedOn: pulumi.decodeInput(map['endedOn'], pulumi.decodeString),
      exceptionsAndWarnings: pulumi.decodeInput(
        map['exceptionsAndWarnings'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      logins: pulumi.decodeInput(
        map['logins'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      orphanedUsersInfo: pulumi.decodeInput(
        map['orphanedUsersInfo'],
        (value) =>
            pulumi.decodeObjectList(value, OrphanedUserInfoResponse.fromMap),
      ),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
      serverRoleResults: pulumi.decodeInput(
        map['serverRoleResults'],
        (value) => pulumi.decodeObjectMap(
          value,
          StartMigrationScenarioServerRoleResultResponse.fromMap,
        ),
      ),
      sourceServerBrandVersion: pulumi.decodeInput(
        map['sourceServerBrandVersion'],
        pulumi.decodeString,
      ),
      sourceServerVersion: pulumi.decodeInput(
        map['sourceServerVersion'],
        pulumi.decodeString,
      ),
      startedOn: pulumi.decodeInput(map['startedOn'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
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
