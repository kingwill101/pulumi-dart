// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a partitioning scheme where an integer range is allocated evenly across a number of partitions.
class const UniformInt64RangePartitionSchemeResponse({
  /// The number of partitions.
  required final pulumi.Input<int> count,

  /// The upper bound of the partition key range that
  /// should be split between the partition ‘Count’
  required final pulumi.Input<double> highKey,

  /// The lower bound of the partition key range that
  /// should be split between the partition ‘Count’
  required final pulumi.Input<double> lowKey,

  /// Enumerates the ways that a service can be partitioned.
  /// Expected value is 'UniformInt64Range'.
  required final pulumi.Input<String> partitionScheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': count,
      'highKey': highKey,
      'lowKey': lowKey,
      'partitionScheme': partitionScheme,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      highKey: pulumi.decodeInput(map['highKey'], pulumi.decodeNumber),
      lowKey: pulumi.decodeInput(map['lowKey'], pulumi.decodeNumber),
      partitionScheme: pulumi.decodeInput(
        map['partitionScheme'],
        pulumi.decodeString,
      ),
    );
  }
}
