// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_catalog_table_storage_descriptor_column.dart';
import 'get_catalog_table_storage_descriptor_schema_reference.dart';
import 'get_catalog_table_storage_descriptor_ser_de_info.dart';
import 'get_catalog_table_storage_descriptor_skewed_info.dart';
import 'get_catalog_table_storage_descriptor_sort_column.dart';

class const GetCatalogTableStorageDescriptor({
  /// List of locations that point to the path where a Delta table is located
  required final pulumi.Input<List<String>> additionalLocations,

  /// List of reducer grouping columns, clustering columns, and bucketing columns in the table.
  required final pulumi.Input<List<String>> bucketColumns,

  /// Configuration block for columns in the table. See `columns` below.
  required final pulumi.Input<List<GetCatalogTableStorageDescriptorColumn>>
  columns,

  /// Whether the data in the table is compressed.
  required final pulumi.Input<bool> compressed,

  /// Input format: SequenceFileInputFormat (binary), or TextInputFormat, or a custom format.
  required final pulumi.Input<String> inputFormat,

  /// Physical location of the table. By default, this takes the form of the warehouse location, followed by the database location in the warehouse, followed by the table name.
  required final pulumi.Input<String> location,

  /// Is if the table contains any dimension columns.
  required final pulumi.Input<int> numberOfBuckets,

  /// Output format: SequenceFileOutputFormat (binary), or IgnoreKeyTextOutputFormat, or a custom format.
  required final pulumi.Input<String> outputFormat,

  /// Map of initialization parameters for the SerDe, in key-value form.
  required final pulumi.Input<Map<String, String>> parameters,

  /// Object that references a schema stored in the AWS Glue Schema Registry. See `schemaReference` below.
  required final pulumi.Input<
    List<GetCatalogTableStorageDescriptorSchemaReference>
  >
  schemaReferences,

  /// Configuration block for serialization and deserialization ("SerDe") information. See `serDeInfo` below.
  required final pulumi.Input<List<GetCatalogTableStorageDescriptorSerDeInfo>>
  serDeInfos,

  /// Configuration block with information about values that appear very frequently in a column (skewed values). See `skewedInfo` below.
  required final pulumi.Input<List<GetCatalogTableStorageDescriptorSkewedInfo>>
  skewedInfos,

  /// Configuration block for the sort order of each bucket in the table. See `sortColumns` below.
  required final pulumi.Input<List<GetCatalogTableStorageDescriptorSortColumn>>
  sortColumns,

  /// Whether the table data is stored in subdirectories.
  required final pulumi.Input<bool> storedAsSubDirectories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLocations': additionalLocations,
      'bucketColumns': bucketColumns,
      'columns':
          pulumi.Input.mapInputValue<
            List<GetCatalogTableStorageDescriptorColumn>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  GetCatalogTableStorageDescriptorColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'compressed': compressed,
      'inputFormat': inputFormat,
      'location': location,
      'numberOfBuckets': numberOfBuckets,
      'outputFormat': outputFormat,
      'parameters': parameters,
      'schemaReferences':
          pulumi.Input.mapInputValue<
            List<GetCatalogTableStorageDescriptorSchemaReference>,
            List<Map<String, dynamic>>
          >(
            schemaReferences,
            (value) =>
                pulumi.Input.encodeList<
                  GetCatalogTableStorageDescriptorSchemaReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serDeInfos':
          pulumi.Input.mapInputValue<
            List<GetCatalogTableStorageDescriptorSerDeInfo>,
            List<Map<String, dynamic>>
          >(
            serDeInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetCatalogTableStorageDescriptorSerDeInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'skewedInfos':
          pulumi.Input.mapInputValue<
            List<GetCatalogTableStorageDescriptorSkewedInfo>,
            List<Map<String, dynamic>>
          >(
            skewedInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetCatalogTableStorageDescriptorSkewedInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sortColumns':
          pulumi.Input.mapInputValue<
            List<GetCatalogTableStorageDescriptorSortColumn>,
            List<Map<String, dynamic>>
          >(
            sortColumns,
            (value) =>
                pulumi.Input.encodeList<
                  GetCatalogTableStorageDescriptorSortColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storedAsSubDirectories': storedAsSubDirectories,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalLocations: pulumi.decodeInput(
        map['additionalLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      bucketColumns: pulumi.decodeInput(
        map['bucketColumns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      columns: pulumi.decodeInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCatalogTableStorageDescriptorColumn.fromMap,
        ),
      ),
      compressed: pulumi.decodeInput(map['compressed'], pulumi.decodeBool),
      inputFormat: pulumi.decodeInput(map['inputFormat'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      numberOfBuckets: pulumi.decodeInput(
        map['numberOfBuckets'],
        pulumi.decodeInt,
      ),
      outputFormat: pulumi.decodeInput(
        map['outputFormat'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      schemaReferences: pulumi.decodeInput(
        map['schemaReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCatalogTableStorageDescriptorSchemaReference.fromMap,
        ),
      ),
      serDeInfos: pulumi.decodeInput(
        map['serDeInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCatalogTableStorageDescriptorSerDeInfo.fromMap,
        ),
      ),
      skewedInfos: pulumi.decodeInput(
        map['skewedInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCatalogTableStorageDescriptorSkewedInfo.fromMap,
        ),
      ),
      sortColumns: pulumi.decodeInput(
        map['sortColumns'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCatalogTableStorageDescriptorSortColumn.fromMap,
        ),
      ),
      storedAsSubDirectories: pulumi.decodeInput(
        map['storedAsSubDirectories'],
        pulumi.decodeBool,
      ),
    );
  }
}
