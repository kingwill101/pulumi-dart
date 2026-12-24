// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes an Azure SQL database output data source.
class const AzureSqlDatabaseOutputDataSourceResponse({
  /// Authentication Mode.
  final pulumi.Input<String?>? authenticationMode,

  /// The name of the Azure SQL database. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<String?>? database,

  /// Max Batch count for write to Sql database, the default value is 10,000. Optional on PUT requests.
  final pulumi.Input<double?>? maxBatchCount,

  /// Max Writer count, currently only 1(single writer) and 0(based on query partition) are available. Optional on PUT requests.
  final pulumi.Input<double?>? maxWriterCount,

  /// The password that will be used to connect to the Azure SQL database. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<String?>? password,

  /// The name of the SQL server containing the Azure SQL database. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<String?>? server,

  /// The name of the table in the Azure SQL database. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<String?>? table,

  /// Indicates the type of data source output will be written to. Required on PUT (CreateOrReplace) requests.
  /// Expected value is 'Microsoft.Sql/Server/Database'.
  required final pulumi.Input<String> type,

  /// The user name that will be used to connect to the Azure SQL database. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationMode': ?authenticationMode,
      'database': ?database,
      'maxBatchCount': ?maxBatchCount,
      'maxWriterCount': ?maxWriterCount,
      'password': ?password,
      'server': ?server,
      'table': ?table,
      'type': type,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationMode: pulumi.decodeOptionalInput(
        map['authenticationMode'],
        pulumi.decodeString,
      ),
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      maxBatchCount: pulumi.decodeOptionalInput(
        map['maxBatchCount'],
        pulumi.decodeNumber,
      ),
      maxWriterCount: pulumi.decodeOptionalInput(
        map['maxWriterCount'],
        pulumi.decodeNumber,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      server: pulumi.decodeOptionalInput(map['server'], pulumi.decodeString),
      table: pulumi.decodeOptionalInput(map['table'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
