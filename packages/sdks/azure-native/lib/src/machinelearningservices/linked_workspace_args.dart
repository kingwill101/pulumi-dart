// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_workspace_props.dart';

/// {@template pulumi_machinelearningservices_linked_workspace_args_doc}
/// The set of arguments for LinkedWorkspace.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_linked_workspace_args_doc}
class const LinkedWorkspaceArgs({
  /// Friendly name of the linked workspace
  final pulumi.Input<String?>? linkName,

  /// Friendly name of the linked workspace
  final pulumi.Input<String?>? name,

  /// LinkedWorkspace specific properties.
  final pulumi.Input<LinkedWorkspaceProps?>? properties,

  /// Name of the resource group in which workspace is located.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of Azure Machine Learning workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkName': ?linkName,
      'name': ?name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedWorkspaceProps,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkName: pulumi.decodeOptionalInput(
        map['linkName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        LinkedWorkspaceProps.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
