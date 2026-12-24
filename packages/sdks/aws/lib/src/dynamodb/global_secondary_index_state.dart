// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'global_secondary_index_key_schema.dart';
import 'global_secondary_index_on_demand_throughput.dart';
import 'global_secondary_index_projection.dart';
import 'global_secondary_index_provisioned_throughput.dart';
import 'global_secondary_index_timeouts.dart';
import 'global_secondary_index_warm_throughput.dart';

/// Input properties used for looking up and filtering GlobalSecondaryIndex resources.
class const GlobalSecondaryIndexState({
  /// ARN of the GSI.
  final pulumi.Input<String?>? arn,

  /// Name of the index.
  final pulumi.Input<String?>? indexName,

  /// Set of nested attribute definitions.
  /// At least 1 element defining a `HASH` is required.
  /// All elements with the `keyType` of `HASH` must precede elements with `keyType` of `RANGE`.
  /// Changing any values in `keySchema` will re-create the resource.
  /// See `keySchema` below.
  final pulumi.Input<List<GlobalSecondaryIndexKeySchema>?>? keySchemas,

  /// Sets the maximum number of read and write units for the index.
  /// See `onDemandThroughput` below.
  /// Only valid if the table's `billingMode` is `PAY_PER_REQUEST`.
  final pulumi.Input<GlobalSecondaryIndexOnDemandThroughput?>?
  onDemandThroughput,

  /// Describes which attributes from the table are represented in the index.
  /// See `projection` below.
  final pulumi.Input<GlobalSecondaryIndexProjection?>? projection,

  /// Provisioned throughput for the index.
  /// See `provisionedThroughput` below.
  /// Required if the table's `billingMode` is `PROVISIONED`.
  final pulumi.Input<GlobalSecondaryIndexProvisionedThroughput?>?
  provisionedThroughput,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the table this index belongs to.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? tableName,
  final pulumi.Input<GlobalSecondaryIndexTimeouts?>? timeouts,

  /// Sets the number of warm read and write units for this index.
  /// See `warmThroughput` below.
  final pulumi.Input<GlobalSecondaryIndexWarmThroughput?>? warmThroughput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'indexName': ?indexName,
      'keySchemas':
          ?pulumi.Input.mapOptionalInputValue<
            List<GlobalSecondaryIndexKeySchema>,
            List<Map<String, dynamic>>
          >(
            keySchemas,
            (value) =>
                pulumi.Input.encodeList<
                  GlobalSecondaryIndexKeySchema,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'onDemandThroughput':
          ?pulumi.Input.mapOptionalInputValue<
            GlobalSecondaryIndexOnDemandThroughput,
            Map<String, dynamic>
          >(onDemandThroughput, (value) => value.toMap()),
      'projection':
          ?pulumi.Input.mapOptionalInputValue<
            GlobalSecondaryIndexProjection,
            Map<String, dynamic>
          >(projection, (value) => value.toMap()),
      'provisionedThroughput':
          ?pulumi.Input.mapOptionalInputValue<
            GlobalSecondaryIndexProvisionedThroughput,
            Map<String, dynamic>
          >(provisionedThroughput, (value) => value.toMap()),
      'region': ?region,
      'tableName': ?tableName,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            GlobalSecondaryIndexTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'warmThroughput':
          ?pulumi.Input.mapOptionalInputValue<
            GlobalSecondaryIndexWarmThroughput,
            Map<String, dynamic>
          >(warmThroughput, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      indexName: pulumi.decodeOptionalInput(
        map['indexName'],
        pulumi.decodeString,
      ),
      keySchemas: pulumi.decodeOptionalInput(
        map['keySchemas'],
        (value) => pulumi.decodeObjectList(
          value,
          GlobalSecondaryIndexKeySchema.fromMap,
        ),
      ),
      onDemandThroughput: pulumi.decodeOptionalObjectInput(
        map['onDemandThroughput'],
        GlobalSecondaryIndexOnDemandThroughput.fromMap,
      ),
      projection: pulumi.decodeOptionalObjectInput(
        map['projection'],
        GlobalSecondaryIndexProjection.fromMap,
      ),
      provisionedThroughput: pulumi.decodeOptionalObjectInput(
        map['provisionedThroughput'],
        GlobalSecondaryIndexProvisionedThroughput.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        GlobalSecondaryIndexTimeouts.fromMap,
      ),
      warmThroughput: pulumi.decodeOptionalObjectInput(
        map['warmThroughput'],
        GlobalSecondaryIndexWarmThroughput.fromMap,
      ),
    );
  }
}
