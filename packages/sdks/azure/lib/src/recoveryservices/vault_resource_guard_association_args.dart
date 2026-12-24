// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_recoveryservices_vault_resource_guard_association_vault_resource_guard_association_args_doc}
/// The set of arguments for VaultResourceGuardAssociation.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_vault_resource_guard_association_vault_resource_guard_association_args_doc}
class const VaultResourceGuardAssociationArgs({
  /// ID of the Resource Guard which should be associated with. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGuardId,

  /// ID of the Recovery Services Vault which should be associated with. Changing this forces a new resource to be created.
  required final pulumi.Input<String> vaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGuardId': resourceGuardId,
      'vaultId': vaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGuardId: pulumi.decodeInput(
        map['resourceGuardId'],
        pulumi.decodeString,
      ),
      vaultId: pulumi.decodeInput(map['vaultId'], pulumi.decodeString),
    );
  }
}
