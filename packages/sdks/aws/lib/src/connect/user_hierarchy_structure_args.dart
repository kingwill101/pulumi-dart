// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_hierarchy_structure_hierarchy_structure.dart';

/// {@template pulumi_connect_user_hierarchy_structure_user_hierarchy_structure_args_doc}
/// The set of arguments for UserHierarchyStructure.
/// {@endtemplate}
/// {@macro pulumi_connect_user_hierarchy_structure_user_hierarchy_structure_args_doc}
class const UserHierarchyStructureArgs({
  /// A block that defines the hierarchy structure's levels. The `hierarchyStructure` block is documented below.
  required final pulumi.Input<UserHierarchyStructureHierarchyStructure>
  hierarchyStructure,

  /// Specifies the identifier of the hosting Amazon Connect Instance.
  required final pulumi.Input<String> instanceId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hierarchyStructure':
          pulumi.Input.mapInputValue<
            UserHierarchyStructureHierarchyStructure,
            Map<String, dynamic>
          >(hierarchyStructure, (value) => value.toMap()),
      'instanceId': instanceId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hierarchyStructure: pulumi.decodeObjectInput(
        map['hierarchyStructure'],
        UserHierarchyStructureHierarchyStructure.fromMap,
      ),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
