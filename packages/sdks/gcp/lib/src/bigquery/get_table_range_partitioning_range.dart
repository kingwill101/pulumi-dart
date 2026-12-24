// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTableRangePartitioningRange({
  /// End of the range partitioning, exclusive.
  required final pulumi.Input<int> end,

  /// The width of each range within the partition.
  required final pulumi.Input<int> interval,

  /// Start of the range partitioning, inclusive.
  required final pulumi.Input<int> start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'end': end, 'interval': interval, 'start': start};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      end: pulumi.decodeInput(map['end'], pulumi.decodeInt),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
      start: pulumi.decodeInput(map['start'], pulumi.decodeInt),
    );
  }
}
