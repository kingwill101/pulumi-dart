// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_operationalinsights_get_analytics_workspace_get_analytics_workspace_args_doc}
/// Arguments for getAnalyticsWorkspace.
/// {@endtemplate}
/// {@macro pulumi_operationalinsights_get_analytics_workspace_get_analytics_workspace_args_doc}
class const GetAnalyticsWorkspaceArgs({
  /// Specifies the name of the Log Analytics Workspace.
  required final pulumi.Input<String> name,

  /// The name of the resource group in which the Log Analytics workspace is located in.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
