// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// CMK Encryption Configuration
class const ElasticEncryptionConfigurationResponse({
  /// Pool Encryption Key Source.
  required final pulumi.Input<String> elasticPoolEncryptionKeySource,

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
        pulumi.decodeString,
      ),
      keyVaultPrivateEndpointResourceId: pulumi.decodeInput(
        map['keyVaultPrivateEndpointResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
