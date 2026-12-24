// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_regions_filter.dart';
import 'get_agent_platform_regions_region.dart';
import 'get_agent_platform_regions_sort.dart';

/// Result data returned by getAgentPlatformRegions.
class const GetAgentPlatformRegionsResult({
  final List<GetAgentPlatformRegionsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetAgentPlatformRegionsRegion>? regions,
  final List<GetAgentPlatformRegionsSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformRegionsFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'regions': ?switch (regions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformRegionsRegion,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformRegionsSort,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformRegionsFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      regions: pulumi.decodeOptional(
        map['regions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformRegionsRegion.fromMap,
        ),
      ),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) =>
            pulumi.decodeObjectList(value, GetAgentPlatformRegionsSort.fromMap),
      ),
    );
  }
}
