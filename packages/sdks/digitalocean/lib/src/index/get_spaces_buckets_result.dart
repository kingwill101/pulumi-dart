// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_spaces_buckets_bucket.dart';
import 'get_spaces_buckets_filter.dart';
import 'get_spaces_buckets_sort.dart';

/// Result data returned by getSpacesBuckets.
class const GetSpacesBucketsResult({
  /// A list of Spaces buckets satisfying any `filter` and `sort` criteria. Each bucket has the following attributes:
  final List<GetSpacesBucketsBucket>? buckets,
  final List<GetSpacesBucketsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetSpacesBucketsSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buckets': ?switch (buckets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSpacesBucketsBucket, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSpacesBucketsFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSpacesBucketsSort, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buckets: pulumi.decodeOptional(
        map['buckets'],
        (value) =>
            pulumi.decodeObjectList(value, GetSpacesBucketsBucket.fromMap),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetSpacesBucketsFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) => pulumi.decodeObjectList(value, GetSpacesBucketsSort.fromMap),
      ),
    );
  }
}
