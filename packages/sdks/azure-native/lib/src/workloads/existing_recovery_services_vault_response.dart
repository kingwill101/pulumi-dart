// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Existing recovery services vault.
class const ExistingRecoveryServicesVaultResponse({
  /// The resource ID of the recovery services vault that has been created.
  required final pulumi.Input<String> id,

  /// The vault type, whether it is existing or has to be created.
  /// Expected value is 'Existing'.
  required final pulumi.Input<String> vaultType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'vaultType': vaultType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      vaultType: pulumi.decodeInput(map['vaultType'], pulumi.decodeString),
    );
  }
}
