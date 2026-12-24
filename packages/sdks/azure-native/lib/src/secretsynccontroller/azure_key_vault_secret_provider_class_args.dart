// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_resource_manager_common_types_extended_location.dart';

/// {@template pulumi_secretsynccontroller_azure_key_vault_secret_provider_class_args_doc}
/// The set of arguments for AzureKeyVaultSecretProviderClass.
/// {@endtemplate}
/// {@macro pulumi_secretsynccontroller_azure_key_vault_secret_provider_class_args_doc}
class const AzureKeyVaultSecretProviderClassArgs({
  /// The name of the AzureKeyVaultSecretProviderClass
  final pulumi.Input<String?>? azureKeyVaultSecretProviderClassName,

  /// The user assigned managed identity client ID that should be used to access the Azure Key Vault.
  required final pulumi.Input<String> clientId,

  /// The complex type of the extended location.
  final pulumi.Input<AzureResourceManagerCommonTypesExtendedLocation?>?
  extendedLocation,

  /// The name of the Azure Key Vault to sync secrets from.
  required final pulumi.Input<String> keyvaultName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Objects defines the desired state of synced K8s secret objects
  final pulumi.Input<String?>? objects,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Azure Active Directory tenant ID that should be used for authenticating requests to the Azure Key Vault.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureKeyVaultSecretProviderClassName':
          ?azureKeyVaultSecretProviderClassName,
      'clientId': clientId,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            AzureResourceManagerCommonTypesExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'keyvaultName': keyvaultName,
      'location': ?location,
      'objects': ?objects,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureKeyVaultSecretProviderClassName: pulumi.decodeOptionalInput(
        map['azureKeyVaultSecretProviderClassName'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        AzureResourceManagerCommonTypesExtendedLocation.fromMap,
      ),
      keyvaultName: pulumi.decodeInput(
        map['keyvaultName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      objects: pulumi.decodeOptionalInput(map['objects'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
