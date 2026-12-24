// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_regions_filter.dart';
import 'get_agent_platform_regions_sort.dart';

/// {@template pulumi_index_get_agent_platform_regions_get_agent_platform_regions_args_doc}
/// Arguments for getAgentPlatformRegions.
/// {@endtemplate}
/// {@macro pulumi_index_get_agent_platform_regions_get_agent_platform_regions_args_doc}
class const GetAgentPlatformRegionsArgs({
  final pulumi.Input<List<GetAgentPlatformRegionsFilter>?>? filters,
  final pulumi.Input<List<GetAgentPlatformRegionsSort>?>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformRegionsFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformRegionsFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformRegionsSort>,
            List<Map<String, dynamic>>
          >(
            sorts,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformRegionsSort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformRegionsFilter.fromMap,
        ),
      ),
      sorts: pulumi.decodeOptionalInput(
        map['sorts'],
        (value) =>
            pulumi.decodeObjectList(value, GetAgentPlatformRegionsSort.fromMap),
      ),
    );
  }
}
