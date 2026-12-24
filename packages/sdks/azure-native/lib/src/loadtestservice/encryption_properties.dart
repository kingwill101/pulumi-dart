// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_properties_identity.dart';

/// Key and identity details for Customer Managed Key encryption of load test resource.
class const EncryptionProperties({
  /// All identity configuration for Customer-managed key settings defining which identity should be used to auth to Key Vault.
  final pulumi.Input<EncryptionPropertiesIdentity?>? identity,

  /// key encryption key Url, versioned. Ex: https://contosovault.vault.azure.net/keys/contosokek/562a4bb76b524a1493a6afe8e536ee78 or https://contosovault.vault.azure.net/keys/contosokek.
  final pulumi.Input<String?>? keyUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionPropertiesIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'keyUrl': ?keyUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        EncryptionPropertiesIdentity.fromMap,
      ),
      keyUrl: pulumi.decodeOptionalInput(map['keyUrl'], pulumi.decodeString),
    );
  }
}
