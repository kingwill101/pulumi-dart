// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_backfill_all_mongodb_excluded_objects.dart';
import 'stream_backfill_all_mysql_excluded_objects.dart';
import 'stream_backfill_all_oracle_excluded_objects.dart';
import 'stream_backfill_all_postgresql_excluded_objects.dart';
import 'stream_backfill_all_salesforce_excluded_objects.dart';
import 'stream_backfill_all_spanner_excluded_objects.dart';
import 'stream_backfill_all_sql_server_excluded_objects.dart';

class const StreamBackfillAll({
  /// MongoDB data source objects to avoid backfilling.
  /// Structure is documented below.
  final pulumi.Input<StreamBackfillAllMongodbExcludedObjects?>?
  mongodbExcludedObjects,

  /// MySQL data source objects to avoid backfilling.
  /// Structure is documented below.
  final pulumi.Input<StreamBackfillAllMysqlExcludedObjects?>?
  mysqlExcludedObjects,

  /// PostgreSQL data source objects to avoid backfilling.
  /// Structure is documented below.
  final pulumi.Input<StreamBackfillAllOracleExcludedObjects?>?
  oracleExcludedObjects,

  /// PostgreSQL data source objects to avoid backfilling.
  /// Structure is documented below.
  final pulumi.Input<StreamBackfillAllPostgresqlExcludedObjects?>?
  postgresqlExcludedObjects,

  /// Salesforce objects to avoid backfilling.
  /// Structure is documented below.
  final pulumi.Input<StreamBackfillAllSalesforceExcludedObjects?>?
  salesforceExcludedObjects,

  /// Spanner objects to avoid backfilling.
  /// Structure is documented below.
  final pulumi.Input<StreamBackfillAllSpannerExcludedObjects?>?
  spannerExcludedObjects,

  /// SQL Server data source objects to avoid backfilling.
  /// Structure is documented below.
  final pulumi.Input<StreamBackfillAllSqlServerExcludedObjects?>?
  sqlServerExcludedObjects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mongodbExcludedObjects':
          ?pulumi.Input.mapOptionalInputValue<
            StreamBackfillAllMongodbExcludedObjects,
            Map<String, dynamic>
          >(mongodbExcludedObjects, (value) => value.toMap()),
      'mysqlExcludedObjects':
          ?pulumi.Input.mapOptionalInputValue<
            StreamBackfillAllMysqlExcludedObjects,
            Map<String, dynamic>
          >(mysqlExcludedObjects, (value) => value.toMap()),
      'oracleExcludedObjects':
          ?pulumi.Input.mapOptionalInputValue<
            StreamBackfillAllOracleExcludedObjects,
            Map<String, dynamic>
          >(oracleExcludedObjects, (value) => value.toMap()),
      'postgresqlExcludedObjects':
          ?pulumi.Input.mapOptionalInputValue<
            StreamBackfillAllPostgresqlExcludedObjects,
            Map<String, dynamic>
          >(postgresqlExcludedObjects, (value) => value.toMap()),
      'salesforceExcludedObjects':
          ?pulumi.Input.mapOptionalInputValue<
            StreamBackfillAllSalesforceExcludedObjects,
            Map<String, dynamic>
          >(salesforceExcludedObjects, (value) => value.toMap()),
      'spannerExcludedObjects':
          ?pulumi.Input.mapOptionalInputValue<
            StreamBackfillAllSpannerExcludedObjects,
            Map<String, dynamic>
          >(spannerExcludedObjects, (value) => value.toMap()),
      'sqlServerExcludedObjects':
          ?pulumi.Input.mapOptionalInputValue<
            StreamBackfillAllSqlServerExcludedObjects,
            Map<String, dynamic>
          >(sqlServerExcludedObjects, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mongodbExcludedObjects: pulumi.decodeOptionalObjectInput(
        map['mongodbExcludedObjects'],
        StreamBackfillAllMongodbExcludedObjects.fromMap,
      ),
      mysqlExcludedObjects: pulumi.decodeOptionalObjectInput(
        map['mysqlExcludedObjects'],
        StreamBackfillAllMysqlExcludedObjects.fromMap,
      ),
      oracleExcludedObjects: pulumi.decodeOptionalObjectInput(
        map['oracleExcludedObjects'],
        StreamBackfillAllOracleExcludedObjects.fromMap,
      ),
      postgresqlExcludedObjects: pulumi.decodeOptionalObjectInput(
        map['postgresqlExcludedObjects'],
        StreamBackfillAllPostgresqlExcludedObjects.fromMap,
      ),
      salesforceExcludedObjects: pulumi.decodeOptionalObjectInput(
        map['salesforceExcludedObjects'],
        StreamBackfillAllSalesforceExcludedObjects.fromMap,
      ),
      spannerExcludedObjects: pulumi.decodeOptionalObjectInput(
        map['spannerExcludedObjects'],
        StreamBackfillAllSpannerExcludedObjects.fromMap,
      ),
      sqlServerExcludedObjects: pulumi.decodeOptionalObjectInput(
        map['sqlServerExcludedObjects'],
        StreamBackfillAllSqlServerExcludedObjects.fromMap,
      ),
    );
  }
}
