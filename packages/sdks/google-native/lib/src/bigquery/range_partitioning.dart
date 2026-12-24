// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'range_partitioning_range.dart';

class const RangePartitioning({
  /// [TrustedTester] [Required] The table is partitioned by this field. The field must be a top-level NULLABLE/REQUIRED field. The only supported type is INTEGER/INT64.
  final pulumi.Input<String?>? field,

  /// [TrustedTester] [Required] Defines the ranges for range partitioning.
  final pulumi.Input<RangePartitioningRange?>? range,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'field': ?field,
      'range':
          ?pulumi.Input.mapOptionalInputValue<
            RangePartitioningRange,
            Map<String, dynamic>
          >(range, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeOptionalInput(map['field'], pulumi.decodeString),
      range: pulumi.decodeOptionalObjectInput(
        map['range'],
        RangePartitioningRange.fromMap,
      ),
    );
  }
}
