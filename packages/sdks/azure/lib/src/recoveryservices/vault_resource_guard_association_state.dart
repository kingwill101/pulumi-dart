// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VaultResourceGuardAssociation resources.
class const VaultResourceGuardAssociationState({
  /// ID of the Resource Guard which should be associated with. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGuardId,

  /// ID of the Recovery Services Vault which should be associated with. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? vaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGuardId': ?resourceGuardId,
      'vaultId': ?vaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGuardId: pulumi.decodeOptionalInput(
        map['resourceGuardId'],
        pulumi.decodeString,
      ),
      vaultId: pulumi.decodeOptionalInput(map['vaultId'], pulumi.decodeString),
    );
  }
}
