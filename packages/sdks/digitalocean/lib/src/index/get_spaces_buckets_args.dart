// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_spaces_buckets_filter.dart';
import 'get_spaces_buckets_sort.dart';

/// {@template pulumi_index_get_spaces_buckets_get_spaces_buckets_args_doc}
/// Arguments for getSpacesBuckets.
/// {@endtemplate}
/// {@macro pulumi_index_get_spaces_buckets_get_spaces_buckets_args_doc}
class const GetSpacesBucketsArgs({
  /// Filter the results.
  /// The `filter` block is documented below.
  final pulumi.Input<List<GetSpacesBucketsFilter>?>? filters,

  /// Sort the results.
  /// The `sort` block is documented below.
  final pulumi.Input<List<GetSpacesBucketsSort>?>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetSpacesBucketsFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetSpacesBucketsFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetSpacesBucketsSort>,
            List<Map<String, dynamic>>
          >(
            sorts,
            (value) =>
                pulumi.Input.encodeList<
                  GetSpacesBucketsSort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetSpacesBucketsFilter.fromMap),
      ),
      sorts: pulumi.decodeOptionalInput(
        map['sorts'],
        (value) => pulumi.decodeObjectList(value, GetSpacesBucketsSort.fromMap),
      ),
    );
  }
}
