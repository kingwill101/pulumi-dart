// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_contract_properties_response.dart';

/// Result data returned by getWorkspaceNamedValue.
class const GetWorkspaceNamedValueResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Unique name of NamedValue. It may contain only letters, digits, period, dash, and underscore characters.
  final String? displayName,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// KeyVault location details of the namedValue.
  final KeyVaultContractPropertiesResponse? keyVault,

  /// The name of the resource
  final String? name,

  /// The provisioning state
  final String? provisioningState,

  /// Determines whether the value is a secret and should be encrypted or not. Default value is false.
  final bool? secret,

  /// Optional tags that when provided can be used to filter the NamedValue list.
  final List<String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Value of the NamedValue. Can contain policy expressions. It may not be empty or consist only of whitespace. This property will not be filled on 'GET' operations! Use '/listSecrets' POST request to get the value.
  final String? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'displayName': ?displayName,
      'id': ?id,
      'keyVault': ?keyVault?.toMap(),
      'name': ?name,
      'provisioningState': ?provisioningState,
      'secret': ?secret,
      'tags': ?tags,
      'type': ?type,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyVault: pulumi.decodeNullableObject(
        map['keyVault'],
        KeyVaultContractPropertiesResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      secret: pulumi.decodeOptional(map['secret'], pulumi.decodeBool),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
    );
  }
}
