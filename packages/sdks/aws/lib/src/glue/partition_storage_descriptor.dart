// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'partition_storage_descriptor_column.dart';
import 'partition_storage_descriptor_ser_de_info.dart';
import 'partition_storage_descriptor_skewed_info.dart';
import 'partition_storage_descriptor_sort_column.dart';

class const PartitionStorageDescriptor({
  /// List of locations that point to the path where a Delta table is located.
  final pulumi.Input<List<String>?>? additionalLocations,

  /// List of reducer grouping columns, clustering columns, and bucketing columns in the table.
  final pulumi.Input<List<String>?>? bucketColumns,

  /// List of the `columns` in the table.
  final pulumi.Input<List<PartitionStorageDescriptorColumn>?>? columns,

  /// True if the data in the table is compressed, or False if not.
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

  /// Serialization/deserialization (SerDe) information.
  final pulumi.Input<PartitionStorageDescriptorSerDeInfo?>? serDeInfo,

  /// Information about values that appear very frequently in a column (skewed values).
  final pulumi.Input<PartitionStorageDescriptorSkewedInfo?>? skewedInfo,

  /// List of `sortColumns` objects specifying the sort order of each bucket in the table.
  final pulumi.Input<List<PartitionStorageDescriptorSortColumn>?>? sortColumns,

  /// True if the table data is stored in subdirectories, or False if not.
  final pulumi.Input<bool?>? storedAsSubDirectories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLocations': ?additionalLocations,
      'bucketColumns': ?bucketColumns,
      'columns':
          ?pulumi.Input.mapOptionalInputValue<
            List<PartitionStorageDescriptorColumn>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  PartitionStorageDescriptorColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'compressed': ?compressed,
      'inputFormat': ?inputFormat,
      'location': ?location,
      'numberOfBuckets': ?numberOfBuckets,
      'outputFormat': ?outputFormat,
      'parameters': ?parameters,
      'serDeInfo':
          ?pulumi.Input.mapOptionalInputValue<
            PartitionStorageDescriptorSerDeInfo,
            Map<String, dynamic>
          >(serDeInfo, (value) => value.toMap()),
      'skewedInfo':
          ?pulumi.Input.mapOptionalInputValue<
            PartitionStorageDescriptorSkewedInfo,
            Map<String, dynamic>
          >(skewedInfo, (value) => value.toMap()),
      'sortColumns':
          ?pulumi.Input.mapOptionalInputValue<
            List<PartitionStorageDescriptorSortColumn>,
            List<Map<String, dynamic>>
          >(
            sortColumns,
            (value) =>
                pulumi.Input.encodeList<
                  PartitionStorageDescriptorSortColumn,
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
          PartitionStorageDescriptorColumn.fromMap,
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
      serDeInfo: pulumi.decodeOptionalObjectInput(
        map['serDeInfo'],
        PartitionStorageDescriptorSerDeInfo.fromMap,
      ),
      skewedInfo: pulumi.decodeOptionalObjectInput(
        map['skewedInfo'],
        PartitionStorageDescriptorSkewedInfo.fromMap,
      ),
      sortColumns: pulumi.decodeOptionalInput(
        map['sortColumns'],
        (value) => pulumi.decodeObjectList(
          value,
          PartitionStorageDescriptorSortColumn.fromMap,
        ),
      ),
      storedAsSubDirectories: pulumi.decodeOptionalInput(
        map['storedAsSubDirectories'],
        pulumi.decodeBool,
      ),
    );
  }
}
