// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_encryption_configuration_key_vault_configuration.dart';

/// Configuration properties for disk encryption
class const DiskEncryptionConfiguration({
  /// The Key Vault that contains your key to use for disk encryption. The Key Vault must be in the same region as the Managed Environment.
  final pulumi.Input<DiskEncryptionConfigurationKeyVaultConfiguration?>?
  keyVaultConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DiskEncryptionConfigurationKeyVaultConfiguration,
            Map<String, dynamic>
          >(keyVaultConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultConfiguration: pulumi.decodeOptionalObjectInput(
        map['keyVaultConfiguration'],
        DiskEncryptionConfigurationKeyVaultConfiguration.fromMap,
      ),
    );
  }
}
