// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the behavior of resources that are no longer managed after the stack is updated or deleted.
class const ActionOnUnmanage({
  /// Specifies an action for a newly unmanaged resource management group.
  final pulumi.Input<dynamic>? managementGroups,

  /// Specifies an action for a newly unmanaged resource group.
  final pulumi.Input<dynamic>? resourceGroups,

  /// Specifies an action for a newly unmanaged resource.
  required final pulumi.Input<dynamic> resources,

  /// Some resources do not support deletion.  This flag will denote how the stack should handle those resources.
  final pulumi.Input<dynamic>? resourcesWithoutDeleteSupport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementGroups': ?managementGroups,
      'resourceGroups': ?resourceGroups,
      'resources': resources,
      'resourcesWithoutDeleteSupport': ?resourcesWithoutDeleteSupport,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementGroups: pulumi.decodeOptionalInput(
        map['managementGroups'],
        (value) => value,
      ),
      resourceGroups: pulumi.decodeOptionalInput(
        map['resourceGroups'],
        (value) => value,
      ),
      resources: pulumi.decodeInput(map['resources'], (value) => value),
      resourcesWithoutDeleteSupport: pulumi.decodeOptionalInput(
        map['resourcesWithoutDeleteSupport'],
        (value) => value,
      ),
    );
  }
}
