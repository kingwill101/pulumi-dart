// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_rdbms_datastream_v1alpha1.dart';
import 'oracle_rdbms_datastream_v1alpha1.dart';

/// Backfill strategy to automatically backfill the Stream's objects. Specific objects can be excluded.
class const BackfillAllStrategyDatastreamV1alpha1({
  /// MySQL data source objects to avoid backfilling.
  final pulumi.Input<MysqlRdbmsDatastreamV1alpha1?>? mysqlExcludedObjects,

  /// Oracle data source objects to avoid backfilling.
  final pulumi.Input<OracleRdbmsDatastreamV1alpha1?>? oracleExcludedObjects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mysqlExcludedObjects':
          ?pulumi.Input.mapOptionalInputValue<
            MysqlRdbmsDatastreamV1alpha1,
            Map<String, dynamic>
          >(mysqlExcludedObjects, (value) => value.toMap()),
      'oracleExcludedObjects':
          ?pulumi.Input.mapOptionalInputValue<
            OracleRdbmsDatastreamV1alpha1,
            Map<String, dynamic>
          >(oracleExcludedObjects, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mysqlExcludedObjects: pulumi.decodeOptionalObjectInput(
        map['mysqlExcludedObjects'],
        MysqlRdbmsDatastreamV1alpha1.fromMap,
      ),
      oracleExcludedObjects: pulumi.decodeOptionalObjectInput(
        map['oracleExcludedObjects'],
        OracleRdbmsDatastreamV1alpha1.fromMap,
      ),
    );
  }
}
