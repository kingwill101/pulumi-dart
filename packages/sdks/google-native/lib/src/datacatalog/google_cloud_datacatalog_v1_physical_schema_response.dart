// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_physical_schema_avro_schema_response.dart';
import 'google_cloud_datacatalog_v1_physical_schema_protobuf_schema_response.dart';
import 'google_cloud_datacatalog_v1_physical_schema_thrift_schema_response.dart';

/// Native schema used by a resource represented as an entry. Used by query engines for deserializing and parsing source data.
class const GoogleCloudDatacatalogV1PhysicalSchemaResponse({
  /// Schema in Avro JSON format.
  required final pulumi.Input<
    GoogleCloudDatacatalogV1PhysicalSchemaAvroSchemaResponse
  >
  avro,

  /// Marks a CSV-encoded data source.
  required final pulumi.Input<Map<String, dynamic>> csv,

  /// Marks an ORC-encoded data source.
  required final pulumi.Input<Map<String, dynamic>> orc,

  /// Marks a Parquet-encoded data source.
  required final pulumi.Input<Map<String, dynamic>> parquet,

  /// Schema in protocol buffer format.
  required final pulumi.Input<
    GoogleCloudDatacatalogV1PhysicalSchemaProtobufSchemaResponse
  >
  protobuf,

  /// Schema in Thrift format.
  required final pulumi.Input<
    GoogleCloudDatacatalogV1PhysicalSchemaThriftSchemaResponse
  >
  thrift,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'avro':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1PhysicalSchemaAvroSchemaResponse,
            Map<String, dynamic>
          >(avro, (value) => value.toMap()),
      'csv': csv,
      'orc': orc,
      'parquet': parquet,
      'protobuf':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1PhysicalSchemaProtobufSchemaResponse,
            Map<String, dynamic>
          >(protobuf, (value) => value.toMap()),
      'thrift':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1PhysicalSchemaThriftSchemaResponse,
            Map<String, dynamic>
          >(thrift, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      avro: pulumi.decodeObjectInput(
        map['avro'],
        GoogleCloudDatacatalogV1PhysicalSchemaAvroSchemaResponse.fromMap,
      ),
      csv: pulumi.decodeInput(
        map['csv'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      orc: pulumi.decodeInput(
        map['orc'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      parquet: pulumi.decodeInput(
        map['parquet'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      protobuf: pulumi.decodeObjectInput(
        map['protobuf'],
        GoogleCloudDatacatalogV1PhysicalSchemaProtobufSchemaResponse.fromMap,
      ),
      thrift: pulumi.decodeObjectInput(
        map['thrift'],
        GoogleCloudDatacatalogV1PhysicalSchemaThriftSchemaResponse.fromMap,
      ),
    );
  }
}
