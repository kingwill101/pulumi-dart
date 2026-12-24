// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_hierarchy_structure_hierarchy_structure.dart';

/// Result data returned by getUserHierarchyStructure.
class const GetUserHierarchyStructureResult({
  /// Block that defines the hierarchy structure's levels. The `hierarchyStructure` block is documented below.
  final List<GetUserHierarchyStructureHierarchyStructure>? hierarchyStructures,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instanceId,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hierarchyStructures': ?switch (hierarchyStructures) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetUserHierarchyStructureHierarchyStructure,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'instanceId': ?instanceId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hierarchyStructures: pulumi.decodeOptional(
        map['hierarchyStructures'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserHierarchyStructureHierarchyStructure.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
