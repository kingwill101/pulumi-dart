// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the behavior of resources that are no longer managed after the stack is updated or deleted.
class const ActionOnUnmanageDeploymentStacksWhatIfResultsAtManagementGroupResponse({
  /// Specifies an action for a newly unmanaged resource management group.
  final pulumi.Input<String?>? managementGroups,

  /// Specifies an action for a newly unmanaged resource group.
  final pulumi.Input<String?>? resourceGroups,

  /// Specifies an action for a newly unmanaged resource.
  required final pulumi.Input<String> resources,

  /// Some resources do not support deletion.  This flag will denote how the stack should handle those resources.
  final pulumi.Input<String?>? resourcesWithoutDeleteSupport,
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
        pulumi.decodeString,
      ),
      resourceGroups: pulumi.decodeOptionalInput(
        map['resourceGroups'],
        pulumi.decodeString,
      ),
      resources: pulumi.decodeInput(map['resources'], pulumi.decodeString),
      resourcesWithoutDeleteSupport: pulumi.decodeOptionalInput(
        map['resourcesWithoutDeleteSupport'],
        pulumi.decodeString,
      ),
    );
  }
}
