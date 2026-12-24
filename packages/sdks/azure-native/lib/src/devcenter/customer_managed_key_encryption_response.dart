// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_managed_key_encryption_response_key_encryption_key_identity.dart';

/// All Customer-managed key encryption properties for the resource.
class const CustomerManagedKeyEncryptionResponse({
  /// All identity configuration for Customer-managed key settings defining which identity should be used to auth to Key Vault.
  final pulumi.Input<
    CustomerManagedKeyEncryptionResponseKeyEncryptionKeyIdentity?
  >?
  keyEncryptionKeyIdentity,

  /// key encryption key Url, versioned or non-versioned. Ex: https://contosovault.vault.azure.net/keys/contosokek/562a4bb76b524a1493a6afe8e536ee78 or https://contosovault.vault.azure.net/keys/contosokek.
  final pulumi.Input<String?>? keyEncryptionKeyUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyEncryptionKeyIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            CustomerManagedKeyEncryptionResponseKeyEncryptionKeyIdentity,
            Map<String, dynamic>
          >(keyEncryptionKeyIdentity, (value) => value.toMap()),
      'keyEncryptionKeyUrl': ?keyEncryptionKeyUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyEncryptionKeyIdentity: pulumi.decodeOptionalObjectInput(
        map['keyEncryptionKeyIdentity'],
        CustomerManagedKeyEncryptionResponseKeyEncryptionKeyIdentity.fromMap,
      ),
      keyEncryptionKeyUrl: pulumi.decodeOptionalInput(
        map['keyEncryptionKeyUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
