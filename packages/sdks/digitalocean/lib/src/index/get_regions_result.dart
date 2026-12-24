// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_regions_filter.dart';
import 'get_regions_region.dart';
import 'get_regions_sort.dart';

/// Result data returned by getRegions.
class const GetRegionsResult({
  final List<GetRegionsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A set of regions satisfying any `filter` and `sort` criteria. Each region has the following attributes:
  final List<GetRegionsRegion>? regions,
  final List<GetRegionsSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRegionsFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'regions': ?switch (regions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRegionsRegion, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRegionsSort, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetRegionsFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      regions: pulumi.decodeOptional(
        map['regions'],
        (value) => pulumi.decodeObjectList(value, GetRegionsRegion.fromMap),
      ),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) => pulumi.decodeObjectList(value, GetRegionsSort.fromMap),
      ),
    );
  }
}
