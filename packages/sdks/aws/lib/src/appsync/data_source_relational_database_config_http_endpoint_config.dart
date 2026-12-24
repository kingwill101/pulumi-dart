// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceRelationalDatabaseConfigHttpEndpointConfig({
  /// AWS secret store ARN for database credentials.
  required final pulumi.Input<String> awsSecretStoreArn,

  /// Logical database name.
  final pulumi.Input<String?>? databaseName,

  /// Amazon RDS cluster identifier.
  required final pulumi.Input<String> dbClusterIdentifier,

  /// AWS Region for RDS HTTP endpoint. Defaults to current region.
  final pulumi.Input<String?>? region,

  /// Logical schema name.
  final pulumi.Input<String?>? schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsSecretStoreArn': awsSecretStoreArn,
      'databaseName': ?databaseName,
      'dbClusterIdentifier': dbClusterIdentifier,
      'region': ?region,
      'schema': ?schema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsSecretStoreArn: pulumi.decodeInput(
        map['awsSecretStoreArn'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      dbClusterIdentifier: pulumi.decodeInput(
        map['dbClusterIdentifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      schema: pulumi.decodeOptionalInput(map['schema'], pulumi.decodeString),
    );
  }
}
