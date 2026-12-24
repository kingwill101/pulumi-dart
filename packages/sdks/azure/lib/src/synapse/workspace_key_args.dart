// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_workspace_key_workspace_key_args_doc}
/// The set of arguments for WorkspaceKey.
/// {@endtemplate}
/// {@macro pulumi_synapse_workspace_key_workspace_key_args_doc}
class const WorkspaceKeyArgs({
  /// Specifies if the workspace should be encrypted with this key.
  ///
  /// &gt; **Note:** Only one key can actively encrypt a workspace. When performing a key rotation, setting a new key as the active key will disable existing keys.
  required final pulumi.Input<bool> active,

  /// Specifies the name of the workspace key. Should match the name of the key in the synapse workspace.
  required final pulumi.Input<String> customerManagedKeyName,

  /// The Azure Key Vault Key Versionless ID to be used as the Customer Managed Key (CMK) for double encryption
  final pulumi.Input<String?>? customerManagedKeyVersionlessId,

  /// The ID of the Synapse Workspace where the encryption key should be configured.
  required final pulumi.Input<String> synapseWorkspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': active,
      'customerManagedKeyName': customerManagedKeyName,
      'customerManagedKeyVersionlessId': ?customerManagedKeyVersionlessId,
      'synapseWorkspaceId': synapseWorkspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeInput(map['active'], pulumi.decodeBool),
      customerManagedKeyName: pulumi.decodeInput(
        map['customerManagedKeyName'],
        pulumi.decodeString,
      ),
      customerManagedKeyVersionlessId: pulumi.decodeOptionalInput(
        map['customerManagedKeyVersionlessId'],
        pulumi.decodeString,
      ),
      synapseWorkspaceId: pulumi.decodeInput(
        map['synapseWorkspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
