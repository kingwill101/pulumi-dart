// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gradientai_regions_filter.dart';
import 'get_gradientai_regions_region.dart';
import 'get_gradientai_regions_sort.dart';

/// Result data returned by getGradientaiRegions.
class const GetGradientaiRegionsResult({
  final List<GetGradientaiRegionsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetGradientaiRegionsRegion>? regions,
  final List<GetGradientaiRegionsSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiRegionsFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'regions': ?switch (regions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiRegionsRegion,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiRegionsSort,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiRegionsFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      regions: pulumi.decodeOptional(
        map['regions'],
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiRegionsRegion.fromMap),
      ),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiRegionsSort.fromMap),
      ),
    );
  }
}
