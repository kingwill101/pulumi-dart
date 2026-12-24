// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// [TrustedTester] [Required] Defines the ranges for range partitioning.
class const RangePartitioningRange({
  /// [TrustedTester] [Required] The end of range partitioning, exclusive.
  final pulumi.Input<String?>? end,

  /// [TrustedTester] [Required] The width of each interval.
  final pulumi.Input<String?>? interval,

  /// [TrustedTester] [Required] The start of range partitioning, inclusive.
  final pulumi.Input<String?>? start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'end': ?end,
      'interval': ?interval,
      'start': ?start,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      end: pulumi.decodeOptionalInput(map['end'], pulumi.decodeString),
      interval: pulumi.decodeOptionalInput(
        map['interval'],
        pulumi.decodeString,
      ),
      start: pulumi.decodeOptionalInput(map['start'], pulumi.decodeString),
    );
  }
}
