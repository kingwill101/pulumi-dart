// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_physical_schema_avro_schema.dart';
import 'google_cloud_datacatalog_v1_physical_schema_protobuf_schema.dart';
import 'google_cloud_datacatalog_v1_physical_schema_thrift_schema.dart';

/// Native schema used by a resource represented as an entry. Used by query engines for deserializing and parsing source data.
class const GoogleCloudDatacatalogV1PhysicalSchema({
  /// Schema in Avro JSON format.
  final pulumi.Input<GoogleCloudDatacatalogV1PhysicalSchemaAvroSchema?>? avro,

  /// Marks a CSV-encoded data source.
  final pulumi.Input<Map<String, dynamic>?>? csv,

  /// Marks an ORC-encoded data source.
  final pulumi.Input<Map<String, dynamic>?>? orc,

  /// Marks a Parquet-encoded data source.
  final pulumi.Input<Map<String, dynamic>?>? parquet,

  /// Schema in protocol buffer format.
  final pulumi.Input<GoogleCloudDatacatalogV1PhysicalSchemaProtobufSchema?>?
  protobuf,

  /// Schema in Thrift format.
  final pulumi.Input<GoogleCloudDatacatalogV1PhysicalSchemaThriftSchema?>?
  thrift,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'avro':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1PhysicalSchemaAvroSchema,
            Map<String, dynamic>
          >(avro, (value) => value.toMap()),
      'csv': ?csv,
      'orc': ?orc,
      'parquet': ?parquet,
      'protobuf':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1PhysicalSchemaProtobufSchema,
            Map<String, dynamic>
          >(protobuf, (value) => value.toMap()),
      'thrift':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1PhysicalSchemaThriftSchema,
            Map<String, dynamic>
          >(thrift, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      avro: pulumi.decodeOptionalObjectInput(
        map['avro'],
        GoogleCloudDatacatalogV1PhysicalSchemaAvroSchema.fromMap,
      ),
      csv: pulumi.decodeOptionalInput(
        map['csv'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      orc: pulumi.decodeOptionalInput(
        map['orc'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      parquet: pulumi.decodeOptionalInput(
        map['parquet'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      protobuf: pulumi.decodeOptionalObjectInput(
        map['protobuf'],
        GoogleCloudDatacatalogV1PhysicalSchemaProtobufSchema.fromMap,
      ),
      thrift: pulumi.decodeOptionalObjectInput(
        map['thrift'],
        GoogleCloudDatacatalogV1PhysicalSchemaThriftSchema.fromMap,
      ),
    );
  }
}
