// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Sql Query/Table/Stored Procedure details.
class const DatasetResponseSqlDataPath({
  /// SQL query timeout. Unit in seconds.
  required final pulumi.Input<double> queryTimeout,

  /// SQL query
  required final pulumi.Input<String> sqlQuery,

  /// SQL storedProcedure name
  required final pulumi.Input<String> sqlStoredProcedureName,

  /// SQL table name
  required final pulumi.Input<String> sqlTableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queryTimeout': queryTimeout,
      'sqlQuery': sqlQuery,
      'sqlStoredProcedureName': sqlStoredProcedureName,
      'sqlTableName': sqlTableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queryTimeout: pulumi.decodeInput(
        map['queryTimeout'],
        pulumi.decodeNumber,
      ),
      sqlQuery: pulumi.decodeInput(map['sqlQuery'], pulumi.decodeString),
      sqlStoredProcedureName: pulumi.decodeInput(
        map['sqlStoredProcedureName'],
        pulumi.decodeString,
      ),
      sqlTableName: pulumi.decodeInput(
        map['sqlTableName'],
        pulumi.decodeString,
      ),
    );
  }
}
