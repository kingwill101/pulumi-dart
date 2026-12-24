// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cassandra_schema_response.dart';

class const CassandraTableGetPropertiesResponseResource({
  /// Analytical TTL.
  final pulumi.Input<int?>? analyticalStorageTtl,

  /// Time to live of the Cosmos DB Cassandra table
  final pulumi.Input<int?>? defaultTtl,

  /// A system generated property representing the resource etag required for optimistic concurrency control.
  required final pulumi.Input<String> etag,

  /// Name of the Cosmos DB Cassandra table
  required final pulumi.Input<String> id,

  /// A system generated property. A unique identifier.
  required final pulumi.Input<String> rid,

  /// Schema of the Cosmos DB Cassandra table
  final pulumi.Input<CassandraSchemaResponse?>? schema,

  /// A system generated property that denotes the last updated timestamp of the resource.
  required final pulumi.Input<double> ts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticalStorageTtl': ?analyticalStorageTtl,
      'defaultTtl': ?defaultTtl,
      'etag': etag,
      'id': id,
      'rid': rid,
      'schema':
          ?pulumi.Input.mapOptionalInputValue<
            CassandraSchemaResponse,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'ts': ts,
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
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      rid: pulumi.decodeInput(map['rid'], pulumi.decodeString),
      schema: pulumi.decodeOptionalObjectInput(
        map['schema'],
        CassandraSchemaResponse.fromMap,
      ),
      ts: pulumi.decodeInput(map['ts'], pulumi.decodeNumber),
    );
  }
}
