// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_range_partitioning_range.dart';

class const TableRangePartitioning({
  /// The field used to determine how to create a range-based
  /// partition.
  required final pulumi.Input<String> field,

  /// Information required to partition based on ranges.
  /// Structure is documented below.
  required final pulumi.Input<TableRangePartitioningRange> range,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'field': field,
      'range':
          pulumi.Input.mapInputValue<
            TableRangePartitioningRange,
            Map<String, dynamic>
          >(range, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeInput(map['field'], pulumi.decodeString),
      range: pulumi.decodeObjectInput(
        map['range'],
        TableRangePartitioningRange.fromMap,
      ),
    );
  }
}
