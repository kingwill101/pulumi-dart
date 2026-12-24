// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// CMK Encryption Configuration
class const ElasticEncryptionConfiguration({
  /// Pool Encryption Key Source.
  required final pulumi.Input<dynamic> elasticPoolEncryptionKeySource,

  /// The resource ID of private endpoint for KeyVault. It must reside in the same VNET as the volume. Only applicable if encryptionKeySource = 'Microsoft.KeyVault'.
  required final pulumi.Input<String> keyVaultPrivateEndpointResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elasticPoolEncryptionKeySource': elasticPoolEncryptionKeySource,
      'keyVaultPrivateEndpointResourceId': keyVaultPrivateEndpointResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elasticPoolEncryptionKeySource: pulumi.decodeInput(
        map['elasticPoolEncryptionKeySource'],
        (value) => value,
      ),
      keyVaultPrivateEndpointResourceId: pulumi.decodeInput(
        map['keyVaultPrivateEndpointResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
