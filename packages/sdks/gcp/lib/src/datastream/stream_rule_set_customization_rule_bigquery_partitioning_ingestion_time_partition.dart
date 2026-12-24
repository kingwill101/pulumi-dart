// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamRuleSetCustomizationRuleBigqueryPartitioningIngestionTimePartition({
  /// Partition granularity.
  /// Possible values are: `PARTITIONING_TIME_GRANULARITY_UNSPECIFIED`, `PARTITIONING_TIME_GRANULARITY_HOUR`, `PARTITIONING_TIME_GRANULARITY_DAY`, `PARTITIONING_TIME_GRANULARITY_MONTH`, `PARTITIONING_TIME_GRANULARITY_YEAR`.
  final pulumi.Input<String?>? partitioningTimeGranularity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'partitioningTimeGranularity': ?partitioningTimeGranularity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partitioningTimeGranularity: pulumi.decodeOptionalInput(
        map['partitioningTimeGranularity'],
        pulumi.decodeString,
      ),
    );
  }
}
