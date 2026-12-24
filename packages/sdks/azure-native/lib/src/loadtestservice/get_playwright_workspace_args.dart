// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_loadtestservice_get_playwright_workspace_args_doc}
/// Arguments for getPlaywrightWorkspace.
/// {@endtemplate}
/// {@macro pulumi_loadtestservice_get_playwright_workspace_args_doc}
class const GetPlaywrightWorkspaceArgs({
  /// The name of the PlaywrightWorkspace
  required final pulumi.Input<String> playwrightWorkspaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'playwrightWorkspaceName': playwrightWorkspaceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      playwrightWorkspaceName: pulumi.decodeInput(
        map['playwrightWorkspaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
