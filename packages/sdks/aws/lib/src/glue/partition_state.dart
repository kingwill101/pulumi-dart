// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'partition_storage_descriptor.dart';

/// Input properties used for looking up and filtering Partition resources.
class const PartitionState({
  /// ID of the Glue Catalog and database to create the table in. If omitted, this defaults to the AWS Account ID plus the database name.
  final pulumi.Input<String?>? catalogId,

  /// Time at which the partition was created.
  final pulumi.Input<String?>? creationTime,

  /// Name of the metadata database where the table metadata resides. For Hive compatibility, this must be all lowercase.
  final pulumi.Input<String?>? databaseName,

  /// Last time at which the partition was accessed.
  final pulumi.Input<String?>? lastAccessedTime,

  /// Last time at which column statistics were computed for this partition.
  final pulumi.Input<String?>? lastAnalyzedTime,

  /// Properties associated with this table, as a list of key-value pairs.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Values that define the partition.
  final pulumi.Input<List<String>?>? partitionValues,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Storage descriptor object containing information about the physical storage of this table. You can refer to the [Glue Developer Guide](https://docs.aws.amazon.com/glue/latest/dg/aws-glue-api-catalog-tables.html#aws-glue-api-catalog-tables-StorageDescriptor) for a full explanation of this object.
  final pulumi.Input<PartitionStorageDescriptor?>? storageDescriptor,

  /// Name of the table. For Hive compatibility, this must be entirely lowercase.
  final pulumi.Input<String?>? tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'creationTime': ?creationTime,
      'databaseName': ?databaseName,
      'lastAccessedTime': ?lastAccessedTime,
      'lastAnalyzedTime': ?lastAnalyzedTime,
      'parameters': ?parameters,
      'partitionValues': ?partitionValues,
      'region': ?region,
      'storageDescriptor':
          ?pulumi.Input.mapOptionalInputValue<
            PartitionStorageDescriptor,
            Map<String, dynamic>
          >(storageDescriptor, (value) => value.toMap()),
      'tableName': ?tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      lastAccessedTime: pulumi.decodeOptionalInput(
        map['lastAccessedTime'],
        pulumi.decodeString,
      ),
      lastAnalyzedTime: pulumi.decodeOptionalInput(
        map['lastAnalyzedTime'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      partitionValues: pulumi.decodeOptionalInput(
        map['partitionValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      storageDescriptor: pulumi.decodeOptionalObjectInput(
        map['storageDescriptor'],
        PartitionStorageDescriptor.fromMap,
      ),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
        pulumi.decodeString,
      ),
    );
  }
}
