// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_workspace_sql_aad_admin_args_doc}
/// The set of arguments for WorkspaceSqlAadAdmin.
/// {@endtemplate}
/// {@macro pulumi_synapse_workspace_sql_aad_admin_args_doc}
class const WorkspaceSqlAadAdminArgs({
  /// Workspace active directory administrator type
  final pulumi.Input<String?>? administratorType,

  /// Login of the workspace active directory administrator
  final pulumi.Input<String?>? login,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Object ID of the workspace active directory administrator
  final pulumi.Input<String?>? sid,

  /// Tenant ID of the workspace active directory administrator
  final pulumi.Input<String?>? tenantId,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorType': ?administratorType,
      'login': ?login,
      'resourceGroupName': resourceGroupName,
      'sid': ?sid,
      'tenantId': ?tenantId,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorType: pulumi.decodeOptionalInput(
        map['administratorType'],
        pulumi.decodeString,
      ),
      login: pulumi.decodeOptionalInput(map['login'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sid: pulumi.decodeOptionalInput(map['sid'], pulumi.decodeString),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
