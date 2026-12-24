// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_scope_key_vault_properties_response.dart';

/// Result data returned by getEncryptionScope.
class const GetEncryptionScopeResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets the creation date and time of the encryption scope in UTC.
  final String? creationTime,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The key vault properties for the encryption scope. This is a required field if encryption scope 'source' attribute is set to 'Microsoft.KeyVault'.
  final EncryptionScopeKeyVaultPropertiesResponse? keyVaultProperties,

  /// Gets the last modification date and time of the encryption scope in UTC.
  final String? lastModifiedTime,

  /// The name of the resource
  final String? name,

  /// A boolean indicating whether or not the service applies a secondary layer of encryption with platform managed keys for data at rest.
  final bool? requireInfrastructureEncryption,

  /// The provider for the encryption scope. Possible values (case-insensitive):  Microsoft.Storage, Microsoft.KeyVault.
  final String? source,

  /// The state of the encryption scope. Possible values (case-insensitive):  Enabled, Disabled.
  final String? state,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'creationTime': ?creationTime,
      'id': ?id,
      'keyVaultProperties': ?keyVaultProperties?.toMap(),
      'lastModifiedTime': ?lastModifiedTime,
      'name': ?name,
      'requireInfrastructureEncryption': ?requireInfrastructureEncryption,
      'source': ?source,
      'state': ?state,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyVaultProperties: pulumi.decodeNullableObject(
        map['keyVaultProperties'],
        EncryptionScopeKeyVaultPropertiesResponse.fromMap,
      ),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      requireInfrastructureEncryption: pulumi.decodeOptional(
        map['requireInfrastructureEncryption'],
        pulumi.decodeBool,
      ),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
