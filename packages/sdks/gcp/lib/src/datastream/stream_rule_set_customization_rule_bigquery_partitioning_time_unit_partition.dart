// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamRuleSetCustomizationRuleBigqueryPartitioningTimeUnitPartition({
  /// The partitioning column.
  required final pulumi.Input<String> column,

  /// Partition granularity.
  /// Possible values are: `PARTITIONING_TIME_GRANULARITY_UNSPECIFIED`, `PARTITIONING_TIME_GRANULARITY_HOUR`, `PARTITIONING_TIME_GRANULARITY_DAY`, `PARTITIONING_TIME_GRANULARITY_MONTH`, `PARTITIONING_TIME_GRANULARITY_YEAR`.
  final pulumi.Input<String?>? partitioningTimeGranularity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'column': column,
      'partitioningTimeGranularity': ?partitioningTimeGranularity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      column: pulumi.decodeInput(map['column'], pulumi.decodeString),
      partitioningTimeGranularity: pulumi.decodeOptionalInput(
        map['partitioningTimeGranularity'],
        pulumi.decodeString,
      ),
    );
  }
}
