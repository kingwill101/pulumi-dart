// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_groups_instance_group.dart';

/// Result data returned by getInstanceGroups.
class const GetInstanceGroupsResult({
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of all retrieved GCE instance groups. Structure is defined below.
  final List<GetInstanceGroupsInstanceGroup>? instanceGroups,

  /// The ID of the project in which the resource belongs.
  final String? project,

  /// The zone of the instance group.
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'id': ?id,
      'instanceGroups': ?switch (instanceGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceGroupsInstanceGroup,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceGroups: pulumi.decodeOptional(
        map['instanceGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceGroupsInstanceGroup.fromMap,
        ),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
