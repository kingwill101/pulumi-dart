// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_table_range_partitioning_range.dart';

class const GetTableRangePartitioning({
  /// The field used to determine how to create a range-based partition.
  required final pulumi.Input<String> field,

  /// Information required to partition based on ranges. Structure is documented below.
  required final pulumi.Input<List<GetTableRangePartitioningRange>> ranges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'field': field,
      'ranges':
          pulumi.Input.mapInputValue<
            List<GetTableRangePartitioningRange>,
            List<Map<String, dynamic>>
          >(
            ranges,
            (value) =>
                pulumi.Input.encodeList<
                  GetTableRangePartitioningRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeInput(map['field'], pulumi.decodeString),
      ranges: pulumi.decodeInput(
        map['ranges'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTableRangePartitioningRange.fromMap,
        ),
      ),
    );
  }
}
