// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hive_table_storage_descriptor_column.dart';
import 'hive_table_storage_descriptor_serde_info.dart';
import 'hive_table_storage_descriptor_skewed_info.dart';
import 'hive_table_storage_descriptor_sort_col.dart';

class const HiveTableStorageDescriptor({
  /// Reducer grouping columns, clustering columns, and bucketing columns.
  final pulumi.Input<List<String>?>? bucketCols,

  /// Specifies the columns of the table (the schema).
  /// Structure is documented below.
  required final pulumi.Input<List<HiveTableStorageDescriptorColumn>> columns,

  /// Whether the table data is compressed.
  final pulumi.Input<bool?>? compressed,

  /// The fully qualified Java class name of the input format.
  final pulumi.Input<String?>? inputFormat,

  /// The Cloud Storage URI where the table data is located.
  final pulumi.Input<String?>? locationUri,

  /// The number of buckets in the table.
  final pulumi.Input<int?>? numBuckets,

  /// The fully qualified Java class name of the output format.
  final pulumi.Input<String?>? outputFormat,

  /// Key-value pairs for the storage descriptor.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Serialization and deserialization information.
  /// Structure is documented below.
  final pulumi.Input<HiveTableStorageDescriptorSerdeInfo?>? serdeInfo,

  /// Table data skew information.
  /// Structure is documented below.
  final pulumi.Input<HiveTableStorageDescriptorSkewedInfo?>? skewedInfo,

  /// Sort order of the data in each bucket.
  /// Structure is documented below.
  final pulumi.Input<List<HiveTableStorageDescriptorSortCol>?>? sortCols,

  /// Whether the table is stored as sub directories.
  final pulumi.Input<bool?>? storedAsSubDirs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketCols': ?bucketCols,
      'columns':
          pulumi.Input.mapInputValue<
            List<HiveTableStorageDescriptorColumn>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  HiveTableStorageDescriptorColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'compressed': ?compressed,
      'inputFormat': ?inputFormat,
      'locationUri': ?locationUri,
      'numBuckets': ?numBuckets,
      'outputFormat': ?outputFormat,
      'parameters': ?parameters,
      'serdeInfo':
          ?pulumi.Input.mapOptionalInputValue<
            HiveTableStorageDescriptorSerdeInfo,
            Map<String, dynamic>
          >(serdeInfo, (value) => value.toMap()),
      'skewedInfo':
          ?pulumi.Input.mapOptionalInputValue<
            HiveTableStorageDescriptorSkewedInfo,
            Map<String, dynamic>
          >(skewedInfo, (value) => value.toMap()),
      'sortCols':
          ?pulumi.Input.mapOptionalInputValue<
            List<HiveTableStorageDescriptorSortCol>,
            List<Map<String, dynamic>>
          >(
            sortCols,
            (value) =>
                pulumi.Input.encodeList<
                  HiveTableStorageDescriptorSortCol,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storedAsSubDirs': ?storedAsSubDirs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketCols: pulumi.decodeOptionalInput(
        map['bucketCols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      columns: pulumi.decodeInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(
          value,
          HiveTableStorageDescriptorColumn.fromMap,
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
      locationUri: pulumi.decodeOptionalInput(
        map['locationUri'],
        pulumi.decodeString,
      ),
      numBuckets: pulumi.decodeOptionalInput(
        map['numBuckets'],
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
      serdeInfo: pulumi.decodeOptionalObjectInput(
        map['serdeInfo'],
        HiveTableStorageDescriptorSerdeInfo.fromMap,
      ),
      skewedInfo: pulumi.decodeOptionalObjectInput(
        map['skewedInfo'],
        HiveTableStorageDescriptorSkewedInfo.fromMap,
      ),
      sortCols: pulumi.decodeOptionalInput(
        map['sortCols'],
        (value) => pulumi.decodeObjectList(
          value,
          HiveTableStorageDescriptorSortCol.fromMap,
        ),
      ),
      storedAsSubDirs: pulumi.decodeOptionalInput(
        map['storedAsSubDirs'],
        pulumi.decodeBool,
      ),
    );
  }
}
