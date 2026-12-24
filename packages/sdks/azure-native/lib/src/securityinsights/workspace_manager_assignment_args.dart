// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assignment_item.dart';

/// {@template pulumi_securityinsights_workspace_manager_assignment_args_doc}
/// The set of arguments for WorkspaceManagerAssignment.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_workspace_manager_assignment_args_doc}
class const WorkspaceManagerAssignmentArgs({
  /// List of resources included in this workspace manager assignment
  required final pulumi.Input<List<AssignmentItem>> items,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource name of the workspace manager group targeted by the workspace manager assignment
  required final pulumi.Input<String> targetResourceName,

  /// The name of the workspace manager assignment
  final pulumi.Input<String?>? workspaceManagerAssignmentName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items':
          pulumi.Input.mapInputValue<
            List<AssignmentItem>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<AssignmentItem, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'resourceGroupName': resourceGroupName,
      'targetResourceName': targetResourceName,
      'workspaceManagerAssignmentName': ?workspaceManagerAssignmentName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeInput(
        map['items'],
        (value) => pulumi.decodeObjectList(value, AssignmentItem.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      targetResourceName: pulumi.decodeInput(
        map['targetResourceName'],
        pulumi.decodeString,
      ),
      workspaceManagerAssignmentName: pulumi.decodeOptionalInput(
        map['workspaceManagerAssignmentName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
