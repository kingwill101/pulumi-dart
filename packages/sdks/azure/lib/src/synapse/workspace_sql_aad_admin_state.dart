// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering WorkspaceSqlAadAdmin resources.
class const WorkspaceSqlAadAdminState({
  /// The login name of the Azure AD SQL Administrator of this Synapse Workspace.
  final pulumi.Input<String?>? login,

  /// The object id of the Azure AD SQL Administrator of this Synapse Workspace.
  final pulumi.Input<String?>? objectId,

  /// The ID of the Synapse Workspace where the Azure AD SQL Administrator should be configured.
  final pulumi.Input<String?>? synapseWorkspaceId,

  /// The tenant id of the Azure AD SQL Administrator of this Synapse Workspace.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'login': ?login,
      'objectId': ?objectId,
      'synapseWorkspaceId': ?synapseWorkspaceId,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      login: pulumi.decodeOptionalInput(map['login'], pulumi.decodeString),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      synapseWorkspaceId: pulumi.decodeOptionalInput(
        map['synapseWorkspaceId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
