// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_connection_info_response.dart';

/// Input for the task that validates connection to Azure SQL Database Managed Instance.
class ConnectToTargetSqlMITaskInputResponse {
  /// Flag for whether to collect agent jobs from target SQL MI server.
  final pulumi.Input<bool?>? collectAgentJobs;

  /// Flag for whether to collect logins from target SQL MI server.
  final pulumi.Input<bool?>? collectLogins;

  /// Connection information for target SQL Server
  final pulumi.Input<SqlConnectionInfoResponse> targetConnectionInfo;

  /// Flag for whether to validate SSIS catalog is reachable on the target SQL MI server.
  final pulumi.Input<bool?>? validateSsisCatalogOnly;

  /// Creates a new [ConnectToTargetSqlMITaskInputResponse].
  /// [collectAgentJobs] Flag for whether to collect agent jobs from target SQL MI server.
  /// [collectLogins] Flag for whether to collect logins from target SQL MI server.
  /// [targetConnectionInfo] Connection information for target SQL Server
  /// [validateSsisCatalogOnly] Flag for whether to validate SSIS catalog is reachable on the target SQL MI server.
  new({
    pulumi.Input<bool?>? collectAgentJobs,
    pulumi.Input<bool?>? collectLogins,
    required this.targetConnectionInfo,
    pulumi.Input<bool?>? validateSsisCatalogOnly,
  }) : collectAgentJobs = collectAgentJobs ?? pulumi.Input.fromValue(true),
       collectLogins = collectLogins ?? pulumi.Input.fromValue(true),
       validateSsisCatalogOnly =
           validateSsisCatalogOnly ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectAgentJobs': ?collectAgentJobs,
      'collectLogins': ?collectLogins,
      'targetConnectionInfo':
          pulumi.Input.mapInputValue<
            SqlConnectionInfoResponse,
            Map<String, dynamic>
          >(targetConnectionInfo, (value) => value.toMap()),
      'validateSsisCatalogOnly': ?validateSsisCatalogOnly,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectAgentJobs: pulumi.decodeOptionalInput(
        map['collectAgentJobs'],
        pulumi.decodeBool,
      ),
      collectLogins: pulumi.decodeOptionalInput(
        map['collectLogins'],
        pulumi.decodeBool,
      ),
      targetConnectionInfo: pulumi.decodeObjectInput(
        map['targetConnectionInfo'],
        SqlConnectionInfoResponse.fromMap,
      ),
      validateSsisCatalogOnly: pulumi.decodeOptionalInput(
        map['validateSsisCatalogOnly'],
        pulumi.decodeBool,
      ),
    );
  }
}
