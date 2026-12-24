// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_encryption_configuration_response_auth.dart';

/// The Key Vault that contains your key to use for disk encryption. The Key Vault must be in the same region as the Managed Environment.
class const DiskEncryptionConfigurationResponseKeyVaultConfiguration({
  /// Configuration properties for the authentication to the Key Vault
  final pulumi.Input<DiskEncryptionConfigurationResponseAuth?>? auth,

  /// Key URL pointing to a key in KeyVault. Version segment of the Url is required.
  final pulumi.Input<String?>? keyUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auth':
          ?pulumi.Input.mapOptionalInputValue<
            DiskEncryptionConfigurationResponseAuth,
            Map<String, dynamic>
          >(auth, (value) => value.toMap()),
      'keyUrl': ?keyUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auth: pulumi.decodeOptionalObjectInput(
        map['auth'],
        DiskEncryptionConfigurationResponseAuth.fromMap,
      ),
      keyUrl: pulumi.decodeOptionalInput(map['keyUrl'], pulumi.decodeString),
    );
  }
}
