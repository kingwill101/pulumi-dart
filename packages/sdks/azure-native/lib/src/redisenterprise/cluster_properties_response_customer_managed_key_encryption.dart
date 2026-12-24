// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_properties_response_key_encryption_key_identity.dart';

/// All Customer-managed key encryption properties for the resource. Set this to an empty object to use Microsoft-managed key encryption.
class const ClusterPropertiesResponseCustomerManagedKeyEncryption({
  /// All identity configuration for Customer-managed key settings defining which identity should be used to auth to Key Vault.
  final pulumi.Input<ClusterPropertiesResponseKeyEncryptionKeyIdentity?>?
  keyEncryptionKeyIdentity,

  /// Key encryption key Url, versioned only. Ex: https://contosovault.vault.azure.net/keys/contosokek/562a4bb76b524a1493a6afe8e536ee78
  final pulumi.Input<String?>? keyEncryptionKeyUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyEncryptionKeyIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterPropertiesResponseKeyEncryptionKeyIdentity,
            Map<String, dynamic>
          >(keyEncryptionKeyIdentity, (value) => value.toMap()),
      'keyEncryptionKeyUrl': ?keyEncryptionKeyUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyEncryptionKeyIdentity: pulumi.decodeOptionalObjectInput(
        map['keyEncryptionKeyIdentity'],
        ClusterPropertiesResponseKeyEncryptionKeyIdentity.fromMap,
      ),
      keyEncryptionKeyUrl: pulumi.decodeOptionalInput(
        map['keyEncryptionKeyUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
