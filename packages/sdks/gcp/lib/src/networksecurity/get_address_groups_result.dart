// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_address_groups_address_group.dart';

/// Result data returned by getAddressGroups.
class const GetAddressGroupsResult({
  /// A list of Address Groups in the selected project or organization and location. Structure is defined below.
  final List<GetAddressGroupsAddressGroup>? addressGroups,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? parent,

  /// The ID of the project in which the resource belongs.
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressGroups': ?switch (addressGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAddressGroupsAddressGroup,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'location': ?location,
      'parent': ?parent,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressGroups: pulumi.decodeOptional(
        map['addressGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAddressGroupsAddressGroup.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
