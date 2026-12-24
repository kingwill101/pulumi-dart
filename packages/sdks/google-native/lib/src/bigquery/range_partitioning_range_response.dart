// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// [TrustedTester] [Required] Defines the ranges for range partitioning.
class const RangePartitioningRangeResponse({
  /// [TrustedTester] [Required] The end of range partitioning, exclusive.
  required final pulumi.Input<String> end,

  /// [TrustedTester] [Required] The width of each interval.
  required final pulumi.Input<String> interval,

  /// [TrustedTester] [Required] The start of range partitioning, inclusive.
  required final pulumi.Input<String> start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'end': end, 'interval': interval, 'start': start};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      end: pulumi.decodeInput(map['end'], pulumi.decodeString),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeString),
      start: pulumi.decodeInput(map['start'], pulumi.decodeString),
    );
  }
}
