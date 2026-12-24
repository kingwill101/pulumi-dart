// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_table_storage_descriptor_column.dart';
import 'catalog_table_storage_descriptor_schema_reference.dart';
import 'catalog_table_storage_descriptor_ser_de_info.dart';
import 'catalog_table_storage_descriptor_skewed_info.dart';
import 'catalog_table_storage_descriptor_sort_column.dart';

class const CatalogTableStorageDescriptor({
  /// List of locations that point to the path where a Delta table is located.
  final pulumi.Input<List<String>?>? additionalLocations,

  /// List of reducer grouping columns, clustering columns, and bucketing columns in the table.
  final pulumi.Input<List<String>?>? bucketColumns,

  /// Configuration block for columns in the table. See `columns` below.
  final pulumi.Input<List<CatalogTableStorageDescriptorColumn>?>? columns,

  /// Whether the data in the table is compressed.
  final pulumi.Input<bool?>? compressed,

  /// Input format: SequenceFileInputFormat (binary), or TextInputFormat, or a custom format.
  final pulumi.Input<String?>? inputFormat,

  /// Physical location of the table. By default this takes the form of the warehouse location, followed by the database location in the warehouse, followed by the table name.
  final pulumi.Input<String?>? location,

  /// Must be specified if the table contains any dimension columns.
  final pulumi.Input<int?>? numberOfBuckets,

  /// Output format: SequenceFileOutputFormat (binary), or IgnoreKeyTextOutputFormat, or a custom format.
  final pulumi.Input<String?>? outputFormat,

  /// User-supplied properties in key-value form.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Object that references a schema stored in the AWS Glue Schema Registry. When creating a table, you can pass an empty list of columns for the schema, and instead use a schema reference. See Schema Reference below.
  final pulumi.Input<CatalogTableStorageDescriptorSchemaReference?>?
  schemaReference,

  /// Configuration block for serialization and deserialization ("SerDe") information. See `serDeInfo` below.
  final pulumi.Input<CatalogTableStorageDescriptorSerDeInfo?>? serDeInfo,

  /// Configuration block with information about values that appear very frequently in a column (skewed values). See `skewedInfo` below.
  final pulumi.Input<CatalogTableStorageDescriptorSkewedInfo?>? skewedInfo,

  /// Configuration block for the sort order of each bucket in the table. See `sortColumns` below.
  final pulumi.Input<List<CatalogTableStorageDescriptorSortColumn>?>?
  sortColumns,

  /// Whether the table data is stored in subdirectories.
  final pulumi.Input<bool?>? storedAsSubDirectories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLocations': ?additionalLocations,
      'bucketColumns': ?bucketColumns,
      'columns':
          ?pulumi.Input.mapOptionalInputValue<
            List<CatalogTableStorageDescriptorColumn>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  CatalogTableStorageDescriptorColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'compressed': ?compressed,
      'inputFormat': ?inputFormat,
      'location': ?location,
      'numberOfBuckets': ?numberOfBuckets,
      'outputFormat': ?outputFormat,
      'parameters': ?parameters,
      'schemaReference':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogTableStorageDescriptorSchemaReference,
            Map<String, dynamic>
          >(schemaReference, (value) => value.toMap()),
      'serDeInfo':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogTableStorageDescriptorSerDeInfo,
            Map<String, dynamic>
          >(serDeInfo, (value) => value.toMap()),
      'skewedInfo':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogTableStorageDescriptorSkewedInfo,
            Map<String, dynamic>
          >(skewedInfo, (value) => value.toMap()),
      'sortColumns':
          ?pulumi.Input.mapOptionalInputValue<
            List<CatalogTableStorageDescriptorSortColumn>,
            List<Map<String, dynamic>>
          >(
            sortColumns,
            (value) =>
                pulumi.Input.encodeList<
                  CatalogTableStorageDescriptorSortColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storedAsSubDirectories': ?storedAsSubDirectories,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalLocations: pulumi.decodeOptionalInput(
        map['additionalLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      bucketColumns: pulumi.decodeOptionalInput(
        map['bucketColumns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(
          value,
          CatalogTableStorageDescriptorColumn.fromMap,
        ),
      ),
      compressed: pulumi.decodeOptionalInput(
        map['compressed'],
        pulumi.decodeBool,
      ),
      inputFormat: pulumi.decodeOptionalInput(
        map['inputFormat'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      numberOfBuckets: pulumi.decodeOptionalInput(
        map['numberOfBuckets'],
        pulumi.decodeInt,
      ),
      outputFormat: pulumi.decodeOptionalInput(
        map['outputFormat'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      schemaReference: pulumi.decodeOptionalObjectInput(
        map['schemaReference'],
        CatalogTableStorageDescriptorSchemaReference.fromMap,
      ),
      serDeInfo: pulumi.decodeOptionalObjectInput(
        map['serDeInfo'],
        CatalogTableStorageDescriptorSerDeInfo.fromMap,
      ),
      skewedInfo: pulumi.decodeOptionalObjectInput(
        map['skewedInfo'],
        CatalogTableStorageDescriptorSkewedInfo.fromMap,
      ),
      sortColumns: pulumi.decodeOptionalInput(
        map['sortColumns'],
        (value) => pulumi.decodeObjectList(
          value,
          CatalogTableStorageDescriptorSortColumn.fromMap,
        ),
      ),
      storedAsSubDirectories: pulumi.decodeOptionalInput(
        map['storedAsSubDirectories'],
        pulumi.decodeBool,
      ),
    );
  }
}
