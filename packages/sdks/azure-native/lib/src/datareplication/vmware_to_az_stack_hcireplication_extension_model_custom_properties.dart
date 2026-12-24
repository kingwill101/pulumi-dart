// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VMware to AzStackHCI Replication extension model custom properties.
class const VMwareToAzStackHCIReplicationExtensionModelCustomProperties({
  /// Gets or sets the ARM Id of the target AzStackHCI fabric.
  required final pulumi.Input<String> azStackHciFabricArmId,

  /// Gets or sets the instance type.
  /// Expected value is 'VMwareToAzStackHCI'.
  required final pulumi.Input<String> instanceType,

  /// Gets or sets the storage account Id.
  final pulumi.Input<String?>? storageAccountId,

  /// Gets or sets the Sas Secret of storage account.
  final pulumi.Input<String?>? storageAccountSasSecretName,

  /// Gets or sets the ARM Id of the source VMware fabric.
  required final pulumi.Input<String> vmwareFabricArmId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azStackHciFabricArmId': azStackHciFabricArmId,
      'instanceType': instanceType,
      'storageAccountId': ?storageAccountId,
      'storageAccountSasSecretName': ?storageAccountSasSecretName,
      'vmwareFabricArmId': vmwareFabricArmId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azStackHciFabricArmId: pulumi.decodeInput(
        map['azStackHciFabricArmId'],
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
      vmwareFabricArmId: pulumi.decodeInput(
        map['vmwareFabricArmId'],
        pulumi.decodeString,
      ),
    );
  }
}
