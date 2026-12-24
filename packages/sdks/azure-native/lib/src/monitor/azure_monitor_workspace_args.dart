// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitor_azure_monitor_workspace_args_doc}
/// The set of arguments for AzureMonitorWorkspace.
/// {@endtemplate}
/// {@macro pulumi_monitor_azure_monitor_workspace_args_doc}
class const AzureMonitorWorkspaceArgs({
  /// The name of the Azure Monitor Workspace. The name is case insensitive
  final pulumi.Input<String?>? azureMonitorWorkspaceName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Gets or sets allow or disallow public network access to Azure Monitor Workspace
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureMonitorWorkspaceName': ?azureMonitorWorkspaceName,
      'location': ?location,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureMonitorWorkspaceName: pulumi.decodeOptionalInput(
        map['azureMonitorWorkspaceName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
