// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_placement_groups_placement_group.dart';

/// Result data returned by getPlacementGroups.
class const GetPlacementGroupsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? mostRecent,

  /// (list) List of all matching placement groups. See `data.hcloud_placement_group` for schema.
  final List<GetPlacementGroupsPlacementGroup>? placementGroups,
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'mostRecent': ?mostRecent,
      'placementGroups': ?switch (placementGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPlacementGroupsPlacementGroup,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      placementGroups: pulumi.decodeOptional(
        map['placementGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPlacementGroupsPlacementGroup.fromMap,
        ),
      ),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
