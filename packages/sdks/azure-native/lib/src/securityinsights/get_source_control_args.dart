// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_get_source_control_args_doc}
/// Arguments for getSourceControl.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_get_source_control_args_doc}
class const GetSourceControlArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Source control Id
  required final pulumi.Input<String> sourceControlId,

  /// The name of the monitor workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'sourceControlId': sourceControlId,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceControlId: pulumi.decodeInput(
        map['sourceControlId'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
