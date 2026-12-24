// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_connection_information.dart';

/// Database Migration Resource properties for SQL database.
class const DatabaseMigrationPropertiesSqlDb({
  /// Expected value is 'SqlDb'.
  required final pulumi.Input<String> kind,

  /// ID for current migration operation.
  final pulumi.Input<String?>? migrationOperationId,

  /// Resource Id of the Migration Service.
  final pulumi.Input<String?>? migrationService,

  /// Error message for migration provisioning failure, if any.
  final pulumi.Input<String?>? provisioningError,

  /// Resource Id of the target resource.
  final pulumi.Input<String?>? scope,

  /// Name of the source database.
  final pulumi.Input<String?>? sourceDatabaseName,

  /// Source SQL Server connection details.
  final pulumi.Input<SqlConnectionInformation?>? sourceSqlConnection,

  /// List of tables to copy.
  final pulumi.Input<List<String>?>? tableList,

  /// Database collation to be used for the target database.
  final pulumi.Input<String?>? targetDatabaseCollation,

  /// Target SQL DB connection details.
  final pulumi.Input<SqlConnectionInformation?>? targetSqlConnection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'migrationOperationId': ?migrationOperationId,
      'migrationService': ?migrationService,
      'provisioningError': ?provisioningError,
      'scope': ?scope,
      'sourceDatabaseName': ?sourceDatabaseName,
      'sourceSqlConnection':
          ?pulumi.Input.mapOptionalInputValue<
            SqlConnectionInformation,
            Map<String, dynamic>
          >(sourceSqlConnection, (value) => value.toMap()),
      'tableList': ?tableList,
      'targetDatabaseCollation': ?targetDatabaseCollation,
      'targetSqlConnection':
          ?pulumi.Input.mapOptionalInputValue<
            SqlConnectionInformation,
            Map<String, dynamic>
          >(targetSqlConnection, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      migrationOperationId: pulumi.decodeOptionalInput(
        map['migrationOperationId'],
        pulumi.decodeString,
      ),
      migrationService: pulumi.decodeOptionalInput(
        map['migrationService'],
        pulumi.decodeString,
      ),
      provisioningError: pulumi.decodeOptionalInput(
        map['provisioningError'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      sourceDatabaseName: pulumi.decodeOptionalInput(
        map['sourceDatabaseName'],
        pulumi.decodeString,
      ),
      sourceSqlConnection: pulumi.decodeOptionalObjectInput(
        map['sourceSqlConnection'],
        SqlConnectionInformation.fromMap,
      ),
      tableList: pulumi.decodeOptionalInput(
        map['tableList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetDatabaseCollation: pulumi.decodeOptionalInput(
        map['targetDatabaseCollation'],
        pulumi.decodeString,
      ),
      targetSqlConnection: pulumi.decodeOptionalObjectInput(
        map['targetSqlConnection'],
        SqlConnectionInformation.fromMap,
      ),
    );
  }
}
