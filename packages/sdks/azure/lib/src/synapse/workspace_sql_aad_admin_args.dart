// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_workspace_sql_aad_admin_workspace_sql_aad_admin_args_doc}
/// The set of arguments for WorkspaceSqlAadAdmin.
/// {@endtemplate}
/// {@macro pulumi_synapse_workspace_sql_aad_admin_workspace_sql_aad_admin_args_doc}
class const WorkspaceSqlAadAdminArgs({
  /// The login name of the Azure AD SQL Administrator of this Synapse Workspace.
  required final pulumi.Input<String> login,

  /// The object id of the Azure AD SQL Administrator of this Synapse Workspace.
  required final pulumi.Input<String> objectId,

  /// The ID of the Synapse Workspace where the Azure AD SQL Administrator should be configured.
  required final pulumi.Input<String> synapseWorkspaceId,

  /// The tenant id of the Azure AD SQL Administrator of this Synapse Workspace.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'login': login,
      'objectId': objectId,
      'synapseWorkspaceId': synapseWorkspaceId,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      login: pulumi.decodeInput(map['login'], pulumi.decodeString),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      synapseWorkspaceId: pulumi.decodeInput(
        map['synapseWorkspaceId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
