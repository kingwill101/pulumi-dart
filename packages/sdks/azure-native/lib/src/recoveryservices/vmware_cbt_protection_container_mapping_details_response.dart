// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VMwareCbt provider specific container mapping details.
class const VMwareCbtProtectionContainerMappingDetailsResponse({
  /// The SKUs to be excluded.
  final pulumi.Input<List<String>?>? excludedSkus,

  /// Gets the class type. Overridden in derived classes.
  /// Expected value is 'VMwareCbt'.
  required final pulumi.Input<String> instanceType,

  /// The target key vault ARM Id.
  required final pulumi.Input<String> keyVaultId,

  /// The target key vault URI.
  required final pulumi.Input<String> keyVaultUri,

  /// The role size to NIC count map.
  required final pulumi.Input<Map<String, int>> roleSizeToNicCountMap,

  /// The secret name of the service bus connection string.
  required final pulumi.Input<String> serviceBusConnectionStringSecretName,

  /// The storage account ARM Id.
  required final pulumi.Input<String> storageAccountId,

  /// The secret name of the storage account.
  required final pulumi.Input<String> storageAccountSasSecretName,

  /// The target location.
  required final pulumi.Input<String> targetLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedSkus': ?excludedSkus,
      'instanceType': instanceType,
      'keyVaultId': keyVaultId,
      'keyVaultUri': keyVaultUri,
      'roleSizeToNicCountMap': roleSizeToNicCountMap,
      'serviceBusConnectionStringSecretName':
          serviceBusConnectionStringSecretName,
      'storageAccountId': storageAccountId,
      'storageAccountSasSecretName': storageAccountSasSecretName,
      'targetLocation': targetLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedSkus: pulumi.decodeOptionalInput(
        map['excludedSkus'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
      keyVaultUri: pulumi.decodeInput(map['keyVaultUri'], pulumi.decodeString),
      roleSizeToNicCountMap: pulumi.decodeInput(
        map['roleSizeToNicCountMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      serviceBusConnectionStringSecretName: pulumi.decodeInput(
        map['serviceBusConnectionStringSecretName'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageAccountSasSecretName: pulumi.decodeInput(
        map['storageAccountSasSecretName'],
        pulumi.decodeString,
      ),
      targetLocation: pulumi.decodeInput(
        map['targetLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
