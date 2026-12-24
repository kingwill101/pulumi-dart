// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobStepOutputTarget({
  /// The ID of the Elastic Job Credential to use when connecting to the output destination.
  final pulumi.Input<String?>? jobCredentialId,

  /// The ID of the output database.
  required final pulumi.Input<String> mssqlDatabaseId,

  /// The name of the output schema. Defaults to `dbo`.
  final pulumi.Input<String?>? schemaName,

  /// The name of the output table.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobCredentialId': ?jobCredentialId,
      'mssqlDatabaseId': mssqlDatabaseId,
      'schemaName': ?schemaName,
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobCredentialId: pulumi.decodeOptionalInput(
        map['jobCredentialId'],
        pulumi.decodeString,
      ),
      mssqlDatabaseId: pulumi.decodeInput(
        map['mssqlDatabaseId'],
        pulumi.decodeString,
      ),
      schemaName: pulumi.decodeOptionalInput(
        map['schemaName'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
