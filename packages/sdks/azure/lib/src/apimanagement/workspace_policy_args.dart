// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_workspace_policy_workspace_policy_args_doc}
/// The set of arguments for WorkspacePolicy.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_workspace_policy_workspace_policy_args_doc}
class const WorkspacePolicyArgs({
  /// Specifies the ID of the API Management Workspace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementWorkspaceId,

  /// Specifies the API Management Workspace Policy as an XML string.
  final pulumi.Input<String?>? xmlContent,

  /// Specifies a publicly accessible URL to a policy XML document.
  ///
  /// &gt; **Note:** Exactly one of `xmlContent` or `xmlLink` must be specified.
  final pulumi.Input<String?>? xmlLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementWorkspaceId': apiManagementWorkspaceId,
      'xmlContent': ?xmlContent,
      'xmlLink': ?xmlLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementWorkspaceId: pulumi.decodeInput(
        map['apiManagementWorkspaceId'],
        pulumi.decodeString,
      ),
      xmlContent: pulumi.decodeOptionalInput(
        map['xmlContent'],
        pulumi.decodeString,
      ),
      xmlLink: pulumi.decodeOptionalInput(map['xmlLink'], pulumi.decodeString),
    );
  }
}
