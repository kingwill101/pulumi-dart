// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// New recovery services vault.
class const NewRecoveryServicesVaultResponse({
  /// The name of the recovery services vault has to be created.
  required final pulumi.Input<String> name,

  /// The name of the resource group where the recovery services vault has to be created.
  required final pulumi.Input<String> resourceGroup,

  /// The vault type, whether it is existing or has to be created.
  /// Expected value is 'New'.
  required final pulumi.Input<String> vaultType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroup': resourceGroup,
      'vaultType': vaultType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroup: pulumi.decodeInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      vaultType: pulumi.decodeInput(map['vaultType'], pulumi.decodeString),
    );
  }
}
