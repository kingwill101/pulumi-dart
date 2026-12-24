// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_table_open_table_format_input_iceberg_input_iceberg_table_input_partition_spec.dart';
import 'catalog_table_open_table_format_input_iceberg_input_iceberg_table_input_schema.dart';
import 'catalog_table_open_table_format_input_iceberg_input_iceberg_table_input_sort_order.dart';

class const CatalogTableOpenTableFormatInputIcebergInputIcebergTableInput({
  /// S3 location where the Iceberg table data will be stored. Maximum length of 2056 characters.
  required final pulumi.Input<String> location,

  /// Partitioning specification that defines how the Iceberg table data will be organized and partitioned for optimal query performance. See `partitionSpec` below.
  final pulumi.Input<
    CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputPartitionSpec?
  >?
  partitionSpec,

  /// Key-value pairs of additional table properties and configuration settings for the Iceberg table.
  final pulumi.Input<Map<String, String>?>? properties,

  /// Schema definition that specifies the structure, field types, and metadata for the Iceberg table. See `schema` below.
  required final pulumi.Input<
    CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputSchema
  >
  schema,

  /// Sort order specification that defines how data should be ordered within each partition to optimize query performance. See `sortOrder` below.
  final pulumi.Input<
    CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputSortOrder?
  >?
  sortOrder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'partitionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputPartitionSpec,
            Map<String, dynamic>
          >(partitionSpec, (value) => value.toMap()),
      'properties': ?properties,
      'schema':
          pulumi.Input.mapInputValue<
            CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputSchema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'sortOrder':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputSortOrder,
            Map<String, dynamic>
          >(sortOrder, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      partitionSpec: pulumi.decodeOptionalObjectInput(
        map['partitionSpec'],
        CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputPartitionSpec
            .fromMap,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      schema: pulumi.decodeObjectInput(
        map['schema'],
        CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputSchema
            .fromMap,
      ),
      sortOrder: pulumi.decodeOptionalObjectInput(
        map['sortOrder'],
        CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputSortOrder
            .fromMap,
      ),
    );
  }
}
