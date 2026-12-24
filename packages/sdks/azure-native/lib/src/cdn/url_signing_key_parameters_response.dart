// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference_response.dart';

/// Url signing key parameters
class const UrlSigningKeyParametersResponse({
  /// Defines the customer defined key Id. This id will exist in the incoming request to indicate the key used to form the hash.
  required final pulumi.Input<String> keyId,

  /// Resource reference to the Azure Key Vault secret. Expected to be in format of /subscriptions/{​​​​​​​​​subscriptionId}​​​​​​​​​/resourceGroups/{​​​​​​​​​resourceGroupName}​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​/providers/Microsoft.KeyVault/vaults/{vaultName}​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​/secrets/{secretName}​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​
  required final pulumi.Input<ResourceReferenceResponse> secretSource,

  /// Version of the secret to be used
  required final pulumi.Input<String> secretVersion,

  /// The type of the secret resource.
  /// Expected value is 'UrlSigningKey'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyId': keyId,
      'secretSource':
          pulumi.Input.mapInputValue<
            ResourceReferenceResponse,
            Map<String, dynamic>
          >(secretSource, (value) => value.toMap()),
      'secretVersion': secretVersion,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyId: pulumi.decodeInput(map['keyId'], pulumi.decodeString),
      secretSource: pulumi.decodeObjectInput(
        map['secretSource'],
        ResourceReferenceResponse.fromMap,
      ),
      secretVersion: pulumi.decodeInput(
        map['secretVersion'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
