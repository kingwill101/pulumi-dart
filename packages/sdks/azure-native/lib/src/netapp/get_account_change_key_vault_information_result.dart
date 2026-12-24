// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_private_endpoint_response.dart';

/// Result data returned by getAccountChangeKeyVaultInformation.
class const GetAccountChangeKeyVaultInformationResult({
  /// The name of the key that should be used for encryption.
  final String? keyName,

  /// Pairs of virtual network ID and private endpoint ID. Every virtual network that has volumes encrypted with customer-managed keys needs its own key vault private endpoint.
  final List<KeyVaultPrivateEndpointResponse>? keyVaultPrivateEndpoints,

  /// Azure resource ID of the key vault/managed HSM that should be used for encryption.
  final String? keyVaultResourceId,

  /// The URI of the key vault/managed HSM that should be used for encryption.
  final String? keyVaultUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': ?keyName,
      'keyVaultPrivateEndpoints': ?switch (keyVaultPrivateEndpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            KeyVaultPrivateEndpointResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'keyVaultResourceId': ?keyVaultResourceId,
      'keyVaultUri': ?keyVaultUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeOptional(map['keyName'], pulumi.decodeString),
      keyVaultPrivateEndpoints: pulumi.decodeOptional(
        map['keyVaultPrivateEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          KeyVaultPrivateEndpointResponse.fromMap,
        ),
      ),
      keyVaultResourceId: pulumi.decodeOptional(
        map['keyVaultResourceId'],
        pulumi.decodeString,
      ),
      keyVaultUri: pulumi.decodeOptional(
        map['keyVaultUri'],
        pulumi.decodeString,
      ),
    );
  }
}
