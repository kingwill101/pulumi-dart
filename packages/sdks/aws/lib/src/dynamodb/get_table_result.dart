// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_table_attribute.dart';
import 'get_table_global_secondary_index.dart';
import 'get_table_local_secondary_index.dart';
import 'get_table_on_demand_throughput.dart';
import 'get_table_point_in_time_recovery.dart';
import 'get_table_replica.dart';
import 'get_table_server_side_encryption.dart';
import 'get_table_ttl.dart';
import 'get_table_warm_throughput.dart';

/// Result data returned by getTable.
class const GetTableResult({
  final String? arn,
  final List<GetTableAttribute>? attributes,
  final String? billingMode,
  final bool? deletionProtectionEnabled,
  final List<GetTableGlobalSecondaryIndex>? globalSecondaryIndexes,
  final String? hashKey,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetTableLocalSecondaryIndex>? localSecondaryIndexes,
  final String? name,
  final List<GetTableOnDemandThroughput>? onDemandThroughputs,
  final GetTablePointInTimeRecovery? pointInTimeRecovery,
  final String? rangeKey,
  final int? readCapacity,
  final String? region,
  final List<GetTableReplica>? replicas,
  final GetTableServerSideEncryption? serverSideEncryption,
  final String? streamArn,
  final bool? streamEnabled,
  final String? streamLabel,
  final String? streamViewType,
  final String? tableClass,
  final Map<String, String>? tags,
  final GetTableTtl? ttl,
  final List<GetTableWarmThroughput>? warmThroughputs,
  final int? writeCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'attributes': ?switch (attributes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetTableAttribute, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'billingMode': ?billingMode,
      'deletionProtectionEnabled': ?deletionProtectionEnabled,
      'globalSecondaryIndexes': ?switch (globalSecondaryIndexes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTableGlobalSecondaryIndex,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'hashKey': ?hashKey,
      'id': ?id,
      'localSecondaryIndexes': ?switch (localSecondaryIndexes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTableLocalSecondaryIndex,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'onDemandThroughputs': ?switch (onDemandThroughputs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTableOnDemandThroughput,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'pointInTimeRecovery': ?pointInTimeRecovery?.toMap(),
      'rangeKey': ?rangeKey,
      'readCapacity': ?readCapacity,
      'region': ?region,
      'replicas': ?switch (replicas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetTableReplica, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'serverSideEncryption': ?serverSideEncryption?.toMap(),
      'streamArn': ?streamArn,
      'streamEnabled': ?streamEnabled,
      'streamLabel': ?streamLabel,
      'streamViewType': ?streamViewType,
      'tableClass': ?tableClass,
      'tags': ?tags,
      'ttl': ?ttl?.toMap(),
      'warmThroughputs': ?switch (warmThroughputs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetTableWarmThroughput, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'writeCapacity': ?writeCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      attributes: pulumi.decodeOptional(
        map['attributes'],
        (value) => pulumi.decodeObjectList(value, GetTableAttribute.fromMap),
      ),
      billingMode: pulumi.decodeOptional(
        map['billingMode'],
        pulumi.decodeString,
      ),
      deletionProtectionEnabled: pulumi.decodeOptional(
        map['deletionProtectionEnabled'],
        pulumi.decodeBool,
      ),
      globalSecondaryIndexes: pulumi.decodeOptional(
        map['globalSecondaryIndexes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTableGlobalSecondaryIndex.fromMap,
        ),
      ),
      hashKey: pulumi.decodeOptional(map['hashKey'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      localSecondaryIndexes: pulumi.decodeOptional(
        map['localSecondaryIndexes'],
        (value) =>
            pulumi.decodeObjectList(value, GetTableLocalSecondaryIndex.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      onDemandThroughputs: pulumi.decodeOptional(
        map['onDemandThroughputs'],
        (value) =>
            pulumi.decodeObjectList(value, GetTableOnDemandThroughput.fromMap),
      ),
      pointInTimeRecovery: pulumi.decodeNullableObject(
        map['pointInTimeRecovery'],
        GetTablePointInTimeRecovery.fromMap,
      ),
      rangeKey: pulumi.decodeOptional(map['rangeKey'], pulumi.decodeString),
      readCapacity: pulumi.decodeOptional(
        map['readCapacity'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      replicas: pulumi.decodeOptional(
        map['replicas'],
        (value) => pulumi.decodeObjectList(value, GetTableReplica.fromMap),
      ),
      serverSideEncryption: pulumi.decodeNullableObject(
        map['serverSideEncryption'],
        GetTableServerSideEncryption.fromMap,
      ),
      streamArn: pulumi.decodeOptional(map['streamArn'], pulumi.decodeString),
      streamEnabled: pulumi.decodeOptional(
        map['streamEnabled'],
        pulumi.decodeBool,
      ),
      streamLabel: pulumi.decodeOptional(
        map['streamLabel'],
        pulumi.decodeString,
      ),
      streamViewType: pulumi.decodeOptional(
        map['streamViewType'],
        pulumi.decodeString,
      ),
      tableClass: pulumi.decodeOptional(map['tableClass'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      ttl: pulumi.decodeNullableObject(map['ttl'], GetTableTtl.fromMap),
      warmThroughputs: pulumi.decodeOptional(
        map['warmThroughputs'],
        (value) =>
            pulumi.decodeObjectList(value, GetTableWarmThroughput.fromMap),
      ),
      writeCapacity: pulumi.decodeOptional(
        map['writeCapacity'],
        pulumi.decodeInt,
      ),
    );
  }
}
