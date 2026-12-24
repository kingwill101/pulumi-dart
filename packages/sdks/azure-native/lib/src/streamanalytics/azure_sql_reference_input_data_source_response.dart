// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes an Azure SQL database reference input data source.
class const AzureSqlReferenceInputDataSourceResponse({
  /// This element is associated with the datasource element. This is the name of the database that output will be written to.
  final pulumi.Input<String?>? database,

  /// This element is associated with the datasource element. This query is used to fetch incremental changes from the SQL database. To use this option, we recommend using temporal tables in Azure SQL Database.
  final pulumi.Input<String?>? deltaSnapshotQuery,

  /// This element is associated with the datasource element. This query is used to fetch data from the sql database.
  final pulumi.Input<String?>? fullSnapshotQuery,

  /// This element is associated with the datasource element. This is the password that will be used to connect to the SQL Database instance.
  final pulumi.Input<String?>? password,

  /// This element is associated with the datasource element. This indicates how frequently the data will be fetched from the database. It is of DateTime format.
  final pulumi.Input<String?>? refreshRate,

  /// Indicates the type of data refresh option.
  final pulumi.Input<String?>? refreshType,

  /// This element is associated with the datasource element. This is the name of the server that contains the database that will be written to.
  final pulumi.Input<String?>? server,

  /// This element is associated with the datasource element. The name of the table in the Azure SQL database..
  final pulumi.Input<String?>? table,

  /// Indicates the type of input data source containing reference data. Required on PUT (CreateOrReplace) requests.
  /// Expected value is 'Microsoft.Sql/Server/Database'.
  required final pulumi.Input<String> type,

  /// This element is associated with the datasource element. This is the user name that will be used to connect to the SQL Database instance.
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': ?database,
      'deltaSnapshotQuery': ?deltaSnapshotQuery,
      'fullSnapshotQuery': ?fullSnapshotQuery,
      'password': ?password,
      'refreshRate': ?refreshRate,
      'refreshType': ?refreshType,
      'server': ?server,
      'table': ?table,
      'type': type,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      deltaSnapshotQuery: pulumi.decodeOptionalInput(
        map['deltaSnapshotQuery'],
        pulumi.decodeString,
      ),
      fullSnapshotQuery: pulumi.decodeOptionalInput(
        map['fullSnapshotQuery'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      refreshRate: pulumi.decodeOptionalInput(
        map['refreshRate'],
        pulumi.decodeString,
      ),
      refreshType: pulumi.decodeOptionalInput(
        map['refreshType'],
        pulumi.decodeString,
      ),
      server: pulumi.decodeOptionalInput(map['server'], pulumi.decodeString),
      table: pulumi.decodeOptionalInput(map['table'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
