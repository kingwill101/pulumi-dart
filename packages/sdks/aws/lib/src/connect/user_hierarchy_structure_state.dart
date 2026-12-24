// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_hierarchy_structure_hierarchy_structure.dart';

/// Input properties used for looking up and filtering UserHierarchyStructure resources.
class const UserHierarchyStructureState({
  /// A block that defines the hierarchy structure's levels. The `hierarchyStructure` block is documented below.
  final pulumi.Input<UserHierarchyStructureHierarchyStructure?>?
  hierarchyStructure,

  /// Specifies the identifier of the hosting Amazon Connect Instance.
  final pulumi.Input<String?>? instanceId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hierarchyStructure':
          ?pulumi.Input.mapOptionalInputValue<
            UserHierarchyStructureHierarchyStructure,
            Map<String, dynamic>
          >(hierarchyStructure, (value) => value.toMap()),
      'instanceId': ?instanceId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hierarchyStructure: pulumi.decodeOptionalObjectInput(
        map['hierarchyStructure'],
        UserHierarchyStructureHierarchyStructure.fromMap,
      ),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
