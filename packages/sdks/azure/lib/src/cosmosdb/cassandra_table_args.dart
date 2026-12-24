// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cassandra_table_autoscale_settings.dart';
import 'cassandra_table_schema.dart';

/// {@template pulumi_cosmosdb_cassandra_table_cassandra_table_args_doc}
/// The set of arguments for CassandraTable.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_cassandra_table_cassandra_table_args_doc}
class const CassandraTableArgs({
  /// Time to live of the Analytical Storage. Possible values are between `-1` and `2147483647` except `0`. `-1` means the Analytical Storage never expires. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** throughput has a maximum value of `1000000` unless a higher limit is requested via Azure Support
  final pulumi.Input<int?>? analyticalStorageTtl,

  /// An `autoscaleSettings` block as defined below. This must be set upon database creation otherwise it cannot be updated without a manual terraform destroy-apply.
  ///
  /// &gt; **Note:** Switching between autoscale and manual throughput is not supported via this provider and must be completed via the Azure Portal and refreshed.
  final pulumi.Input<CassandraTableAutoscaleSettings?>? autoscaleSettings,

  /// The ID of the Cosmos DB Cassandra Keyspace to create the table within. Changing this forces a new resource to be created.
  required final pulumi.Input<String> cassandraKeyspaceId,

  /// Time to live of the Cosmos DB Cassandra table. Possible values are at least `-1`. `-1` means the Cassandra table never expires.
  final pulumi.Input<int?>? defaultTtl,

  /// Specifies the name of the Cosmos DB Cassandra Table. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `schema` block as defined below.
  required final pulumi.Input<CassandraTableSchema> schema,

  /// The throughput of Cassandra KeySpace (RU/s). Must be set in increments of `100`. The minimum value is `400`. This must be set upon database creation otherwise it cannot be updated without a manual terraform destroy-apply.
  final pulumi.Input<int?>? throughput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticalStorageTtl': ?analyticalStorageTtl,
      'autoscaleSettings':
          ?pulumi.Input.mapOptionalInputValue<
            CassandraTableAutoscaleSettings,
            Map<String, dynamic>
          >(autoscaleSettings, (value) => value.toMap()),
      'cassandraKeyspaceId': cassandraKeyspaceId,
      'defaultTtl': ?defaultTtl,
      'name': ?name,
      'schema':
          pulumi.Input.mapInputValue<
            CassandraTableSchema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'throughput': ?throughput,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyticalStorageTtl: pulumi.decodeOptionalInput(
        map['analyticalStorageTtl'],
        pulumi.decodeInt,
      ),
      autoscaleSettings: pulumi.decodeOptionalObjectInput(
        map['autoscaleSettings'],
        CassandraTableAutoscaleSettings.fromMap,
      ),
      cassandraKeyspaceId: pulumi.decodeInput(
        map['cassandraKeyspaceId'],
        pulumi.decodeString,
      ),
      defaultTtl: pulumi.decodeOptionalInput(
        map['defaultTtl'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      schema: pulumi.decodeObjectInput(
        map['schema'],
        CassandraTableSchema.fromMap,
      ),
      throughput: pulumi.decodeOptionalInput(
        map['throughput'],
        pulumi.decodeInt,
      ),
    );
  }
}
