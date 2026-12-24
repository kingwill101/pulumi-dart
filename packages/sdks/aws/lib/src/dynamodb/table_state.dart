// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_attribute.dart';
import 'table_global_secondary_index.dart';
import 'table_global_table_witness.dart';
import 'table_import_table.dart';
import 'table_local_secondary_index.dart';
import 'table_on_demand_throughput.dart';
import 'table_point_in_time_recovery.dart';
import 'table_replica.dart';
import 'table_server_side_encryption.dart';
import 'table_ttl.dart';
import 'table_warm_throughput.dart';

/// Input properties used for looking up and filtering Table resources.
class const TableState({
  /// ARN of the table
  /// * `replica.*.arn` - ARN of the replica
  /// * `replica.*.stream_arn` - ARN of the replica Table Stream. Only available when `streamEnabled = true`.
  /// * `replica.*.stream_label` - Timestamp, in ISO 8601 format, for the replica stream. Note that this timestamp is not a unique identifier for the stream on its own. However, the combination of AWS customer ID, table name and this field is guaranteed to be unique. It can be used for creating CloudWatch Alarms. Only available when `streamEnabled = true`.
  final pulumi.Input<String?>? arn,

  /// Set of nested attribute definitions. Only required for `hashKey` and `rangeKey` attributes. See below.
  final pulumi.Input<List<TableAttribute>?>? attributes,

  /// Controls how you are charged for read and write throughput and how you manage capacity. The valid values are `PROVISIONED` and `PAY_PER_REQUEST`. Defaults to `PROVISIONED`.
  final pulumi.Input<String?>? billingMode,

  /// Enables deletion protection for table. Defaults to `false`.
  final pulumi.Input<bool?>? deletionProtectionEnabled,

  /// Describe a GSI for the table; subject to the normal limits on the number of GSIs, projected attributes, etc. See below.
  final pulumi.Input<List<TableGlobalSecondaryIndex>?>? globalSecondaryIndexes,

  /// Witness Region in a Multi-Region Strong Consistency deployment. **Note** This must be used alongside a single `replica` with `consistencyMode` set to `STRONG`. Other combinations will fail to provision. See below.
  final pulumi.Input<TableGlobalTableWitness?>? globalTableWitness,

  /// Attribute to use as the hash (partition) key. Must also be defined as an `attribute`. See below.
  final pulumi.Input<String?>? hashKey,

  /// Import Amazon S3 data into a new table. See below.
  final pulumi.Input<TableImportTable?>? importTable,

  /// Describe an LSI on the table; these can only be allocated _at creation_ so you cannot change this definition after you have created the resource. See below.
  final pulumi.Input<List<TableLocalSecondaryIndex>?>? localSecondaryIndexes,

  /// Unique within a region name of the table.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Sets the maximum number of read and write units for the specified on-demand table. See below.
  final pulumi.Input<TableOnDemandThroughput?>? onDemandThroughput,

  /// Enable point-in-time recovery options. See below.
  final pulumi.Input<TablePointInTimeRecovery?>? pointInTimeRecovery,

  /// Attribute to use as the range (sort) key. Must also be defined as an `attribute`, see below.
  final pulumi.Input<String?>? rangeKey,

  /// Number of read units for this table. If the `billingMode` is `PROVISIONED`, this field is required.
  final pulumi.Input<int?>? readCapacity,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block(s) with [DynamoDB Global Tables V2 (version 2019.11.21)](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/globaltables.V2.html) replication configurations. See below.
  final pulumi.Input<List<TableReplica>?>? replicas,

  /// ARN of backup to restore.
  final pulumi.Input<String?>? restoreBackupArn,

  /// Time of the point-in-time recovery point to restore.
  final pulumi.Input<String?>? restoreDateTime,

  /// Name of the table to restore. Must match the name of an existing table.
  final pulumi.Input<String?>? restoreSourceName,

  /// ARN of the source table to restore. Must be supplied for cross-region restores.
  final pulumi.Input<String?>? restoreSourceTableArn,

  /// If set, restores table to the most recent point-in-time recovery point.
  final pulumi.Input<bool?>? restoreToLatestTime,

  /// Encryption at rest options. AWS DynamoDB tables are automatically encrypted at rest with an AWS-owned Customer Master Key if this argument isn't specified. Must be supplied for cross-region restores. See below.
  final pulumi.Input<TableServerSideEncryption?>? serverSideEncryption,

  /// ARN of the Table Stream. Only available when `streamEnabled = true`
  final pulumi.Input<String?>? streamArn,

  /// Whether Streams are enabled.
  final pulumi.Input<bool?>? streamEnabled,

  /// Timestamp, in ISO 8601 format, for this stream. Note that this timestamp is not a unique identifier for the stream on its own. However, the combination of AWS customer ID, table name and this field is guaranteed to be unique. It can be used for creating CloudWatch Alarms. Only available when `streamEnabled = true`.
  final pulumi.Input<String?>? streamLabel,

  /// When an item in the table is modified, StreamViewType determines what information is written to the table's stream.
  /// Valid values are `KEYS_ONLY`, `NEW_IMAGE`, `OLD_IMAGE`, `NEW_AND_OLD_IMAGES`.
  /// Only valid when `streamEnabled` is true.
  final pulumi.Input<String?>? streamViewType,

  /// Storage class of the table.
  /// Valid values are `STANDARD` and `STANDARD_INFREQUENT_ACCESS`.
  /// Default value is `STANDARD`.
  final pulumi.Input<String?>? tableClass,

  /// A map of tags to populate on the created table. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Configuration block for TTL. See below.
  final pulumi.Input<TableTtl?>? ttl,

  /// Sets the number of warm read and write units for the specified table. See below.
  final pulumi.Input<TableWarmThroughput?>? warmThroughput,

  /// Number of write units for this table. If the `billingMode` is `PROVISIONED`, this field is required.
  final pulumi.Input<int?>? writeCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<TableAttribute>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<TableAttribute, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'billingMode': ?billingMode,
      'deletionProtectionEnabled': ?deletionProtectionEnabled,
      'globalSecondaryIndexes':
          ?pulumi.Input.mapOptionalInputValue<
            List<TableGlobalSecondaryIndex>,
            List<Map<String, dynamic>>
          >(
            globalSecondaryIndexes,
            (value) =>
                pulumi.Input.encodeList<
                  TableGlobalSecondaryIndex,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'globalTableWitness':
          ?pulumi.Input.mapOptionalInputValue<
            TableGlobalTableWitness,
            Map<String, dynamic>
          >(globalTableWitness, (value) => value.toMap()),
      'hashKey': ?hashKey,
      'importTable':
          ?pulumi.Input.mapOptionalInputValue<
            TableImportTable,
            Map<String, dynamic>
          >(importTable, (value) => value.toMap()),
      'localSecondaryIndexes':
          ?pulumi.Input.mapOptionalInputValue<
            List<TableLocalSecondaryIndex>,
            List<Map<String, dynamic>>
          >(
            localSecondaryIndexes,
            (value) =>
                pulumi.Input.encodeList<
                  TableLocalSecondaryIndex,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'onDemandThroughput':
          ?pulumi.Input.mapOptionalInputValue<
            TableOnDemandThroughput,
            Map<String, dynamic>
          >(onDemandThroughput, (value) => value.toMap()),
      'pointInTimeRecovery':
          ?pulumi.Input.mapOptionalInputValue<
            TablePointInTimeRecovery,
            Map<String, dynamic>
          >(pointInTimeRecovery, (value) => value.toMap()),
      'rangeKey': ?rangeKey,
      'readCapacity': ?readCapacity,
      'region': ?region,
      'replicas':
          ?pulumi.Input.mapOptionalInputValue<
            List<TableReplica>,
            List<Map<String, dynamic>>
          >(
            replicas,
            (value) =>
                pulumi.Input.encodeList<TableReplica, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'restoreBackupArn': ?restoreBackupArn,
      'restoreDateTime': ?restoreDateTime,
      'restoreSourceName': ?restoreSourceName,
      'restoreSourceTableArn': ?restoreSourceTableArn,
      'restoreToLatestTime': ?restoreToLatestTime,
      'serverSideEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            TableServerSideEncryption,
            Map<String, dynamic>
          >(serverSideEncryption, (value) => value.toMap()),
      'streamArn': ?streamArn,
      'streamEnabled': ?streamEnabled,
      'streamLabel': ?streamLabel,
      'streamViewType': ?streamViewType,
      'tableClass': ?tableClass,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'ttl':
          ?pulumi.Input.mapOptionalInputValue<TableTtl, Map<String, dynamic>>(
            ttl,
            (value) => value.toMap(),
          ),
      'warmThroughput':
          ?pulumi.Input.mapOptionalInputValue<
            TableWarmThroughput,
            Map<String, dynamic>
          >(warmThroughput, (value) => value.toMap()),
      'writeCapacity': ?writeCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeObjectList(value, TableAttribute.fromMap),
      ),
      billingMode: pulumi.decodeOptionalInput(
        map['billingMode'],
        pulumi.decodeString,
      ),
      deletionProtectionEnabled: pulumi.decodeOptionalInput(
        map['deletionProtectionEnabled'],
        pulumi.decodeBool,
      ),
      globalSecondaryIndexes: pulumi.decodeOptionalInput(
        map['globalSecondaryIndexes'],
        (value) =>
            pulumi.decodeObjectList(value, TableGlobalSecondaryIndex.fromMap),
      ),
      globalTableWitness: pulumi.decodeOptionalObjectInput(
        map['globalTableWitness'],
        TableGlobalTableWitness.fromMap,
      ),
      hashKey: pulumi.decodeOptionalInput(map['hashKey'], pulumi.decodeString),
      importTable: pulumi.decodeOptionalObjectInput(
        map['importTable'],
        TableImportTable.fromMap,
      ),
      localSecondaryIndexes: pulumi.decodeOptionalInput(
        map['localSecondaryIndexes'],
        (value) =>
            pulumi.decodeObjectList(value, TableLocalSecondaryIndex.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      onDemandThroughput: pulumi.decodeOptionalObjectInput(
        map['onDemandThroughput'],
        TableOnDemandThroughput.fromMap,
      ),
      pointInTimeRecovery: pulumi.decodeOptionalObjectInput(
        map['pointInTimeRecovery'],
        TablePointInTimeRecovery.fromMap,
      ),
      rangeKey: pulumi.decodeOptionalInput(
        map['rangeKey'],
        pulumi.decodeString,
      ),
      readCapacity: pulumi.decodeOptionalInput(
        map['readCapacity'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicas: pulumi.decodeOptionalInput(
        map['replicas'],
        (value) => pulumi.decodeObjectList(value, TableReplica.fromMap),
      ),
      restoreBackupArn: pulumi.decodeOptionalInput(
        map['restoreBackupArn'],
        pulumi.decodeString,
      ),
      restoreDateTime: pulumi.decodeOptionalInput(
        map['restoreDateTime'],
        pulumi.decodeString,
      ),
      restoreSourceName: pulumi.decodeOptionalInput(
        map['restoreSourceName'],
        pulumi.decodeString,
      ),
      restoreSourceTableArn: pulumi.decodeOptionalInput(
        map['restoreSourceTableArn'],
        pulumi.decodeString,
      ),
      restoreToLatestTime: pulumi.decodeOptionalInput(
        map['restoreToLatestTime'],
        pulumi.decodeBool,
      ),
      serverSideEncryption: pulumi.decodeOptionalObjectInput(
        map['serverSideEncryption'],
        TableServerSideEncryption.fromMap,
      ),
      streamArn: pulumi.decodeOptionalInput(
        map['streamArn'],
        pulumi.decodeString,
      ),
      streamEnabled: pulumi.decodeOptionalInput(
        map['streamEnabled'],
        pulumi.decodeBool,
      ),
      streamLabel: pulumi.decodeOptionalInput(
        map['streamLabel'],
        pulumi.decodeString,
      ),
      streamViewType: pulumi.decodeOptionalInput(
        map['streamViewType'],
        pulumi.decodeString,
      ),
      tableClass: pulumi.decodeOptionalInput(
        map['tableClass'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      ttl: pulumi.decodeOptionalObjectInput(map['ttl'], TableTtl.fromMap),
      warmThroughput: pulumi.decodeOptionalObjectInput(
        map['warmThroughput'],
        TableWarmThroughput.fromMap,
      ),
      writeCapacity: pulumi.decodeOptionalInput(
        map['writeCapacity'],
        pulumi.decodeInt,
      ),
    );
  }
}
