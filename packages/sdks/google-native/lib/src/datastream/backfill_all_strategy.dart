// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_rdbms.dart';
import 'oracle_rdbms.dart';
import 'postgresql_rdbms.dart';

/// Backfill strategy to automatically backfill the Stream's objects. Specific objects can be excluded.
class const BackfillAllStrategy({
  /// MySQL data source objects to avoid backfilling.
  final pulumi.Input<MysqlRdbms?>? mysqlExcludedObjects,

  /// Oracle data source objects to avoid backfilling.
  final pulumi.Input<OracleRdbms?>? oracleExcludedObjects,

  /// PostgreSQL data source objects to avoid backfilling.
  final pulumi.Input<PostgresqlRdbms?>? postgresqlExcludedObjects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mysqlExcludedObjects':
          ?pulumi.Input.mapOptionalInputValue<MysqlRdbms, Map<String, dynamic>>(
            mysqlExcludedObjects,
            (value) => value.toMap(),
          ),
      'oracleExcludedObjects':
          ?pulumi.Input.mapOptionalInputValue<
            OracleRdbms,
            Map<String, dynamic>
          >(oracleExcludedObjects, (value) => value.toMap()),
      'postgresqlExcludedObjects':
          ?pulumi.Input.mapOptionalInputValue<
            PostgresqlRdbms,
            Map<String, dynamic>
          >(postgresqlExcludedObjects, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mysqlExcludedObjects: pulumi.decodeOptionalObjectInput(
        map['mysqlExcludedObjects'],
        MysqlRdbms.fromMap,
      ),
      oracleExcludedObjects: pulumi.decodeOptionalObjectInput(
        map['oracleExcludedObjects'],
        OracleRdbms.fromMap,
      ),
      postgresqlExcludedObjects: pulumi.decodeOptionalObjectInput(
        map['postgresqlExcludedObjects'],
        PostgresqlRdbms.fromMap,
      ),
    );
  }
}
