// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cassandra_schema.dart';

/// Cosmos DB Cassandra table id object
class const CassandraTableResource({
  /// Analytical TTL.
  final pulumi.Input<int?>? analyticalStorageTtl,

  /// Time to live of the Cosmos DB Cassandra table
  final pulumi.Input<int?>? defaultTtl,

  /// Name of the Cosmos DB Cassandra table
  required final pulumi.Input<String> id,

  /// Schema of the Cosmos DB Cassandra table
  final pulumi.Input<CassandraSchema?>? schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticalStorageTtl': ?analyticalStorageTtl,
      'defaultTtl': ?defaultTtl,
      'id': id,
      'schema':
          ?pulumi.Input.mapOptionalInputValue<
            CassandraSchema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyticalStorageTtl: pulumi.decodeOptionalInput(
        map['analyticalStorageTtl'],
        pulumi.decodeInt,
      ),
      defaultTtl: pulumi.decodeOptionalInput(
        map['defaultTtl'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      schema: pulumi.decodeOptionalObjectInput(
        map['schema'],
        CassandraSchema.fromMap,
      ),
    );
  }
}
