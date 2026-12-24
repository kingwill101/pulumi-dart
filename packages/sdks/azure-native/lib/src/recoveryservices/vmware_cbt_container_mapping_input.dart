// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VMwareCbt container mapping input.
class const VMwareCbtContainerMappingInput({
  /// The class type.
  /// Expected value is 'VMwareCbt'.
  required final pulumi.Input<String> instanceType,

  /// The target key vault ARM Id.
  final pulumi.Input<String?>? keyVaultId,

  /// The target key vault URL.
  final pulumi.Input<String?>? keyVaultUri,

  /// The secret name of the service bus connection string.
  final pulumi.Input<String?>? serviceBusConnectionStringSecretName,

  /// The storage account ARM Id.
  required final pulumi.Input<String> storageAccountId,

  /// The secret name of the storage account.
  final pulumi.Input<String?>? storageAccountSasSecretName,

  /// The target location.
  required final pulumi.Input<String> targetLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceType': instanceType,
      'keyVaultId': ?keyVaultId,
      'keyVaultUri': ?keyVaultUri,
      'serviceBusConnectionStringSecretName':
          ?serviceBusConnectionStringSecretName,
      'storageAccountId': storageAccountId,
      'storageAccountSasSecretName': ?storageAccountSasSecretName,
      'targetLocation': targetLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      keyVaultId: pulumi.decodeOptionalInput(
        map['keyVaultId'],
        pulumi.decodeString,
      ),
      keyVaultUri: pulumi.decodeOptionalInput(
        map['keyVaultUri'],
        pulumi.decodeString,
      ),
      serviceBusConnectionStringSecretName: pulumi.decodeOptionalInput(
        map['serviceBusConnectionStringSecretName'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageAccountSasSecretName: pulumi.decodeOptionalInput(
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
