// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderFeaturesKeyVault({
  /// When enabled soft-deleted `azure.keyvault.KeyVault` resources will be permanently deleted (e.g purged), when destroyed
  final pulumi.Input<bool?>? purgeSoftDeleteOnDestroy,

  /// When enabled soft-deleted `azure.keyvault.Certificate` resources will be permanently deleted (e.g purged), when destroyed
  final pulumi.Input<bool?>? purgeSoftDeletedCertificatesOnDestroy,

  /// When enabled soft-deleted `azure.keyvault.ManagedHardwareSecurityModuleKey` resources will be permanently deleted (e.g purged), when destroyed
  final pulumi.Input<bool?>?
  purgeSoftDeletedHardwareSecurityModuleKeysOnDestroy,

  /// When enabled soft-deleted `azure.keyvault.ManagedHardwareSecurityModule` resources will be permanently deleted (e.g purged), when destroyed
  final pulumi.Input<bool?>? purgeSoftDeletedHardwareSecurityModulesOnDestroy,

  /// When enabled soft-deleted `azure.keyvault.Key` resources will be permanently deleted (e.g purged), when destroyed
  final pulumi.Input<bool?>? purgeSoftDeletedKeysOnDestroy,

  /// When enabled soft-deleted `azure.keyvault.Secret` resources will be permanently deleted (e.g purged), when destroyed
  final pulumi.Input<bool?>? purgeSoftDeletedSecretsOnDestroy,

  /// When enabled soft-deleted `azure.keyvault.Certificate` resources will be restored, instead of creating new ones
  final pulumi.Input<bool?>? recoverSoftDeletedCertificates,

  /// When enabled soft-deleted `azure.keyvault.ManagedHardwareSecurityModuleKey` resources will be restored, instead of creating new ones
  final pulumi.Input<bool?>? recoverSoftDeletedHardwareSecurityModuleKeys,

  /// When enabled soft-deleted `azure.keyvault.KeyVault` resources will be restored, instead of creating new ones
  final pulumi.Input<bool?>? recoverSoftDeletedKeyVaults,

  /// When enabled soft-deleted `azure.keyvault.Key` resources will be restored, instead of creating new ones
  final pulumi.Input<bool?>? recoverSoftDeletedKeys,

  /// When enabled soft-deleted `azure.keyvault.Secret` resources will be restored, instead of creating new ones
  final pulumi.Input<bool?>? recoverSoftDeletedSecrets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'purgeSoftDeleteOnDestroy': ?purgeSoftDeleteOnDestroy,
      'purgeSoftDeletedCertificatesOnDestroy':
          ?purgeSoftDeletedCertificatesOnDestroy,
      'purgeSoftDeletedHardwareSecurityModuleKeysOnDestroy':
          ?purgeSoftDeletedHardwareSecurityModuleKeysOnDestroy,
      'purgeSoftDeletedHardwareSecurityModulesOnDestroy':
          ?purgeSoftDeletedHardwareSecurityModulesOnDestroy,
      'purgeSoftDeletedKeysOnDestroy': ?purgeSoftDeletedKeysOnDestroy,
      'purgeSoftDeletedSecretsOnDestroy': ?purgeSoftDeletedSecretsOnDestroy,
      'recoverSoftDeletedCertificates': ?recoverSoftDeletedCertificates,
      'recoverSoftDeletedHardwareSecurityModuleKeys':
          ?recoverSoftDeletedHardwareSecurityModuleKeys,
      'recoverSoftDeletedKeyVaults': ?recoverSoftDeletedKeyVaults,
      'recoverSoftDeletedKeys': ?recoverSoftDeletedKeys,
      'recoverSoftDeletedSecrets': ?recoverSoftDeletedSecrets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      purgeSoftDeleteOnDestroy: pulumi.decodeOptionalInput(
        map['purgeSoftDeleteOnDestroy'],
        pulumi.decodeBool,
      ),
      purgeSoftDeletedCertificatesOnDestroy: pulumi.decodeOptionalInput(
        map['purgeSoftDeletedCertificatesOnDestroy'],
        pulumi.decodeBool,
      ),
      purgeSoftDeletedHardwareSecurityModuleKeysOnDestroy: pulumi
          .decodeOptionalInput(
            map['purgeSoftDeletedHardwareSecurityModuleKeysOnDestroy'],
            pulumi.decodeBool,
          ),
      purgeSoftDeletedHardwareSecurityModulesOnDestroy: pulumi
          .decodeOptionalInput(
            map['purgeSoftDeletedHardwareSecurityModulesOnDestroy'],
            pulumi.decodeBool,
          ),
      purgeSoftDeletedKeysOnDestroy: pulumi.decodeOptionalInput(
        map['purgeSoftDeletedKeysOnDestroy'],
        pulumi.decodeBool,
      ),
      purgeSoftDeletedSecretsOnDestroy: pulumi.decodeOptionalInput(
        map['purgeSoftDeletedSecretsOnDestroy'],
        pulumi.decodeBool,
      ),
      recoverSoftDeletedCertificates: pulumi.decodeOptionalInput(
        map['recoverSoftDeletedCertificates'],
        pulumi.decodeBool,
      ),
      recoverSoftDeletedHardwareSecurityModuleKeys: pulumi.decodeOptionalInput(
        map['recoverSoftDeletedHardwareSecurityModuleKeys'],
        pulumi.decodeBool,
      ),
      recoverSoftDeletedKeyVaults: pulumi.decodeOptionalInput(
        map['recoverSoftDeletedKeyVaults'],
        pulumi.decodeBool,
      ),
      recoverSoftDeletedKeys: pulumi.decodeOptionalInput(
        map['recoverSoftDeletedKeys'],
        pulumi.decodeBool,
      ),
      recoverSoftDeletedSecrets: pulumi.decodeOptionalInput(
        map['recoverSoftDeletedSecrets'],
        pulumi.decodeBool,
      ),
    );
  }
}
