// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_rdbms_response.dart';
import 'oracle_rdbms_response.dart';
import 'postgresql_rdbms_response.dart';

/// Backfill strategy to automatically backfill the Stream's objects. Specific objects can be excluded.
class const BackfillAllStrategyResponse({
  /// MySQL data source objects to avoid backfilling.
  required final pulumi.Input<MysqlRdbmsResponse> mysqlExcludedObjects,

  /// Oracle data source objects to avoid backfilling.
  required final pulumi.Input<OracleRdbmsResponse> oracleExcludedObjects,

  /// PostgreSQL data source objects to avoid backfilling.
  required final pulumi.Input<PostgresqlRdbmsResponse>
  postgresqlExcludedObjects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mysqlExcludedObjects':
          pulumi.Input.mapInputValue<MysqlRdbmsResponse, Map<String, dynamic>>(
            mysqlExcludedObjects,
            (value) => value.toMap(),
          ),
      'oracleExcludedObjects':
          pulumi.Input.mapInputValue<OracleRdbmsResponse, Map<String, dynamic>>(
            oracleExcludedObjects,
            (value) => value.toMap(),
          ),
      'postgresqlExcludedObjects':
          pulumi.Input.mapInputValue<
            PostgresqlRdbmsResponse,
            Map<String, dynamic>
          >(postgresqlExcludedObjects, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mysqlExcludedObjects: pulumi.decodeObjectInput(
        map['mysqlExcludedObjects'],
        MysqlRdbmsResponse.fromMap,
      ),
      oracleExcludedObjects: pulumi.decodeObjectInput(
        map['oracleExcludedObjects'],
        OracleRdbmsResponse.fromMap,
      ),
      postgresqlExcludedObjects: pulumi.decodeObjectInput(
        map['postgresqlExcludedObjects'],
        PostgresqlRdbmsResponse.fromMap,
      ),
    );
  }
}
