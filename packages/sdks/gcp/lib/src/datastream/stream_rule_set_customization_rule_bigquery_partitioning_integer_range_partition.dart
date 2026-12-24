// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamRuleSetCustomizationRuleBigqueryPartitioningIntegerRangePartition({
  /// The partitioning column.
  required final pulumi.Input<String> column,

  /// The ending value for range partitioning (exclusive).
  required final pulumi.Input<int> end,

  /// The interval of each range within the partition.
  required final pulumi.Input<int> interval,

  /// The starting value for range partitioning (inclusive).
  required final pulumi.Input<int> start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'column': column,
      'end': end,
      'interval': interval,
      'start': start,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      column: pulumi.decodeInput(map['column'], pulumi.decodeString),
      end: pulumi.decodeInput(map['end'], pulumi.decodeInt),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
      start: pulumi.decodeInput(map['start'], pulumi.decodeInt),
    );
  }
}
