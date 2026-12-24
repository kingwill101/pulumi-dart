// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_global_secondary_index_key_schema.dart';
import 'table_global_secondary_index_on_demand_throughput.dart';
import 'table_global_secondary_index_warm_throughput.dart';

class const TableGlobalSecondaryIndex({
  /// Name of the hash key in the index; must be defined as an attribute in the resource. Mutually exclusive with `keySchema`. Use `keySchema` instead.
  final pulumi.Input<String?>? hashKey,

  /// Configuration block(s) for the key schema. Mutually exclusive with `hashKey` and `rangeKey`. Required if `hashKey` is not specified. Supports multi-attribute keys for the [Multi-Attribute Keys design pattern](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/GSI.DesignPattern.MultiAttributeKeys.html). See below.
  final pulumi.Input<List<TableGlobalSecondaryIndexKeySchema>?>? keySchemas,

  /// Name of the index.
  required final pulumi.Input<String> name,

  /// Only required with `INCLUDE` as a projection type; a list of attributes to project into the index. These do not need to be defined as attributes on the table.
  final pulumi.Input<List<String>?>? nonKeyAttributes,

  /// Sets the maximum number of read and write units for the specified on-demand index. See below.
  final pulumi.Input<TableGlobalSecondaryIndexOnDemandThroughput?>?
  onDemandThroughput,

  /// One of `ALL`, `INCLUDE` or `KEYS_ONLY` where `ALL` projects every attribute into the index, `KEYS_ONLY` projects into the index only the table and index hashKey and sortKey attributes, `INCLUDE` projects into the index all of the attributes that are defined in `nonKeyAttributes` in addition to the attributes that `KEYS_ONLY` project.
  required final pulumi.Input<String> projectionType,

  /// Name of the range key; must be defined as an attribute in the resource. Mutually exclusive with `keySchema`. Use `keySchema` instead.
  final pulumi.Input<String?>? rangeKey,

  /// Number of read units for this index. Must be set if billingMode is set to PROVISIONED.
  final pulumi.Input<int?>? readCapacity,

  /// Sets the number of warm read and write units for this index. See below.
  final pulumi.Input<TableGlobalSecondaryIndexWarmThroughput?>? warmThroughput,

  /// Number of write units for this index. Must be set if billingMode is set to PROVISIONED.
  final pulumi.Input<int?>? writeCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hashKey': ?hashKey,
      'keySchemas':
          ?pulumi.Input.mapOptionalInputValue<
            List<TableGlobalSecondaryIndexKeySchema>,
            List<Map<String, dynamic>>
          >(
            keySchemas,
            (value) =>
                pulumi.Input.encodeList<
                  TableGlobalSecondaryIndexKeySchema,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'nonKeyAttributes': ?nonKeyAttributes,
      'onDemandThroughput':
          ?pulumi.Input.mapOptionalInputValue<
            TableGlobalSecondaryIndexOnDemandThroughput,
            Map<String, dynamic>
          >(onDemandThroughput, (value) => value.toMap()),
      'projectionType': projectionType,
      'rangeKey': ?rangeKey,
      'readCapacity': ?readCapacity,
      'warmThroughput':
          ?pulumi.Input.mapOptionalInputValue<
            TableGlobalSecondaryIndexWarmThroughput,
            Map<String, dynamic>
          >(warmThroughput, (value) => value.toMap()),
      'writeCapacity': ?writeCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hashKey: pulumi.decodeOptionalInput(map['hashKey'], pulumi.decodeString),
      keySchemas: pulumi.decodeOptionalInput(
        map['keySchemas'],
        (value) => pulumi.decodeObjectList(
          value,
          TableGlobalSecondaryIndexKeySchema.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nonKeyAttributes: pulumi.decodeOptionalInput(
        map['nonKeyAttributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      onDemandThroughput: pulumi.decodeOptionalObjectInput(
        map['onDemandThroughput'],
        TableGlobalSecondaryIndexOnDemandThroughput.fromMap,
      ),
      projectionType: pulumi.decodeInput(
        map['projectionType'],
        pulumi.decodeString,
      ),
      rangeKey: pulumi.decodeOptionalInput(
        map['rangeKey'],
        pulumi.decodeString,
      ),
      readCapacity: pulumi.decodeOptionalInput(
        map['readCapacity'],
        pulumi.decodeInt,
      ),
      warmThroughput: pulumi.decodeOptionalObjectInput(
        map['warmThroughput'],
        TableGlobalSecondaryIndexWarmThroughput.fromMap,
      ),
      writeCapacity: pulumi.decodeOptionalInput(
        map['writeCapacity'],
        pulumi.decodeInt,
      ),
    );
  }
}
