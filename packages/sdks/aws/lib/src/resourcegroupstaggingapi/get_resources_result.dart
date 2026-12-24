// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resources_resource_tag_mapping_list.dart';
import 'get_resources_tag_filter.dart';

/// Result data returned by getResources.
class const GetResourcesResult({
  final bool? excludeCompliantResources,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? includeComplianceDetails,
  final String? region,
  final List<String>? resourceArnLists,

  /// List of objects matching the search criteria.
  final List<GetResourcesResourceTagMappingList>? resourceTagMappingLists,
  final List<String>? resourceTypeFilters,
  final List<GetResourcesTagFilter>? tagFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeCompliantResources': ?excludeCompliantResources,
      'id': ?id,
      'includeComplianceDetails': ?includeComplianceDetails,
      'region': ?region,
      'resourceArnLists': ?resourceArnLists,
      'resourceTagMappingLists': ?switch (resourceTagMappingLists) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResourcesResourceTagMappingList,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceTypeFilters': ?resourceTypeFilters,
      'tagFilters': ?switch (tagFilters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetResourcesTagFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeCompliantResources: pulumi.decodeOptional(
        map['excludeCompliantResources'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includeComplianceDetails: pulumi.decodeOptional(
        map['includeComplianceDetails'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resourceArnLists: pulumi.decodeOptional(
        map['resourceArnLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceTagMappingLists: pulumi.decodeOptional(
        map['resourceTagMappingLists'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResourcesResourceTagMappingList.fromMap,
        ),
      ),
      resourceTypeFilters: pulumi.decodeOptional(
        map['resourceTypeFilters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagFilters: pulumi.decodeOptional(
        map['tagFilters'],
        (value) =>
            pulumi.decodeObjectList(value, GetResourcesTagFilter.fromMap),
      ),
    );
  }
}
