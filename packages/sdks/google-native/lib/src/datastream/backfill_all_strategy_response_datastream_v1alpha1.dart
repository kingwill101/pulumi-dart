// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_rdbms_response_datastream_v1alpha1.dart';
import 'oracle_rdbms_response_datastream_v1alpha1.dart';

/// Backfill strategy to automatically backfill the Stream's objects. Specific objects can be excluded.
class const BackfillAllStrategyResponseDatastreamV1alpha1({
  /// MySQL data source objects to avoid backfilling.
  required final pulumi.Input<MysqlRdbmsResponseDatastreamV1alpha1>
  mysqlExcludedObjects,

  /// Oracle data source objects to avoid backfilling.
  required final pulumi.Input<OracleRdbmsResponseDatastreamV1alpha1>
  oracleExcludedObjects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mysqlExcludedObjects':
          pulumi.Input.mapInputValue<
            MysqlRdbmsResponseDatastreamV1alpha1,
            Map<String, dynamic>
          >(mysqlExcludedObjects, (value) => value.toMap()),
      'oracleExcludedObjects':
          pulumi.Input.mapInputValue<
            OracleRdbmsResponseDatastreamV1alpha1,
            Map<String, dynamic>
          >(oracleExcludedObjects, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mysqlExcludedObjects: pulumi.decodeObjectInput(
        map['mysqlExcludedObjects'],
        MysqlRdbmsResponseDatastreamV1alpha1.fromMap,
      ),
      oracleExcludedObjects: pulumi.decodeObjectInput(
        map['oracleExcludedObjects'],
        OracleRdbmsResponseDatastreamV1alpha1.fromMap,
      ),
    );
  }
}
