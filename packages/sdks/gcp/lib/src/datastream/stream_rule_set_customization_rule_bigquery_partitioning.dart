// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_rule_set_customization_rule_bigquery_partitioning_ingestion_time_partition.dart';
import 'stream_rule_set_customization_rule_bigquery_partitioning_integer_range_partition.dart';
import 'stream_rule_set_customization_rule_bigquery_partitioning_time_unit_partition.dart';

class const StreamRuleSetCustomizationRuleBigqueryPartitioning({
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    StreamRuleSetCustomizationRuleBigqueryPartitioningIngestionTimePartition?
  >?
  ingestionTimePartition,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    StreamRuleSetCustomizationRuleBigqueryPartitioningIntegerRangePartition?
  >?
  integerRangePartition,

  /// If true, queries over the table require a partition filter.
  final pulumi.Input<bool?>? requirePartitionFilter,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    StreamRuleSetCustomizationRuleBigqueryPartitioningTimeUnitPartition?
  >?
  timeUnitPartition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ingestionTimePartition':
          ?pulumi.Input.mapOptionalInputValue<
            StreamRuleSetCustomizationRuleBigqueryPartitioningIngestionTimePartition,
            Map<String, dynamic>
          >(ingestionTimePartition, (value) => value.toMap()),
      'integerRangePartition':
          ?pulumi.Input.mapOptionalInputValue<
            StreamRuleSetCustomizationRuleBigqueryPartitioningIntegerRangePartition,
            Map<String, dynamic>
          >(integerRangePartition, (value) => value.toMap()),
      'requirePartitionFilter': ?requirePartitionFilter,
      'timeUnitPartition':
          ?pulumi.Input.mapOptionalInputValue<
            StreamRuleSetCustomizationRuleBigqueryPartitioningTimeUnitPartition,
            Map<String, dynamic>
          >(timeUnitPartition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingestionTimePartition: pulumi.decodeOptionalObjectInput(
        map['ingestionTimePartition'],
        StreamRuleSetCustomizationRuleBigqueryPartitioningIngestionTimePartition
            .fromMap,
      ),
      integerRangePartition: pulumi.decodeOptionalObjectInput(
        map['integerRangePartition'],
        StreamRuleSetCustomizationRuleBigqueryPartitioningIntegerRangePartition
            .fromMap,
      ),
      requirePartitionFilter: pulumi.decodeOptionalInput(
        map['requirePartitionFilter'],
        pulumi.decodeBool,
      ),
      timeUnitPartition: pulumi.decodeOptionalObjectInput(
        map['timeUnitPartition'],
        StreamRuleSetCustomizationRuleBigqueryPartitioningTimeUnitPartition
            .fromMap,
      ),
    );
  }
}
