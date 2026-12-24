// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// HyperV to AzStackHCI Replication extension model custom properties.
class const HyperVToAzStackHCIReplicationExtensionModelCustomProperties({
  /// Gets or sets the ARM Id of the target AzStackHCI fabric.
  required final pulumi.Input<String> azStackHciFabricArmId,

  /// Gets or sets the ARM Id of the source HyperV fabric.
  required final pulumi.Input<String> hyperVFabricArmId,

  /// Gets or sets the instance type.
  /// Expected value is 'HyperVToAzStackHCI'.
  required final pulumi.Input<String> instanceType,

  /// Gets or sets the storage account Id.
  final pulumi.Input<String?>? storageAccountId,

  /// Gets or sets the Sas Secret of storage account.
  final pulumi.Input<String?>? storageAccountSasSecretName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azStackHciFabricArmId': azStackHciFabricArmId,
      'hyperVFabricArmId': hyperVFabricArmId,
      'instanceType': instanceType,
      'storageAccountId': ?storageAccountId,
      'storageAccountSasSecretName': ?storageAccountSasSecretName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azStackHciFabricArmId: pulumi.decodeInput(
        map['azStackHciFabricArmId'],
        pulumi.decodeString,
      ),
      hyperVFabricArmId: pulumi.decodeInput(
        map['hyperVFabricArmId'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageAccountSasSecretName: pulumi.decodeOptionalInput(
        map['storageAccountSasSecretName'],
        pulumi.decodeString,
      ),
    );
  }
}
