// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_service_azure_blob_storage_key_vault_sas_token.dart';
import 'linked_service_azure_blob_storage_sas_token_linked_key_vault_key.dart';
import 'linked_service_azure_blob_storage_service_principal_linked_key_vault_key.dart';

/// {@template pulumi_datafactory_linked_service_azure_blob_storage_linked_service_azure_blob_storage_args_doc}
/// The set of arguments for LinkedServiceAzureBlobStorage.
/// {@endtemplate}
/// {@macro pulumi_datafactory_linked_service_azure_blob_storage_linked_service_azure_blob_storage_args_doc}
class const LinkedServiceAzureBlobStorageArgs({
  /// A map of additional properties to associate with the Data Factory Linked Service.
  ///
  /// The following supported arguments are specific to Azure Blob Storage Linked Service:
  final pulumi.Input<Map<String, String>?>? additionalProperties,

  /// List of tags that can be used for describing the Data Factory Linked Service.
  final pulumi.Input<List<String>?>? annotations,

  /// The connection string. Conflicts with `connectionStringInsecure`, `sasUri` and `serviceEndpoint`.
  final pulumi.Input<String?>? connectionString,

  /// The connection string sent insecurely. Conflicts with `connectionString`, `sasUri` and `serviceEndpoint`.
  ///
  /// &gt; **Note:** `connectionString` uses the Azure [SecureString](https://learn.microsoft.com/en-us/dotnet/api/microsoft.azure.management.datafactory.models.securestring) to encrypt the contents within the REST payload sent to Azure whilst the `connectionStringInsecure` is sent as a regular string. Both properties are still sent using SSL/HTTPS. At this time the portal will not decrypt Secure Strings so the `connectionString` property in the portal will show as `******` whilst `connectionStringInsecure` will be viewable in the portal.
  final pulumi.Input<String?>? connectionStringInsecure,

  /// The Data Factory ID in which to associate the Linked Service with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// The description for the Data Factory Linked Service.
  final pulumi.Input<String?>? description,

  /// The integration runtime reference to associate with the Data Factory Linked Service.
  final pulumi.Input<String?>? integrationRuntimeName,
  final pulumi.Input<LinkedServiceAzureBlobStorageKeyVaultSasToken?>?
  keyVaultSasToken,

  /// Specifies the name of the Data Factory Linked Service. Changing this forces a new resource to be created. Must be unique within a data factory. See the [Microsoft documentation](https://docs.microsoft.com/azure/data-factory/naming-rules) for all restrictions.
  final pulumi.Input<String?>? name,

  /// A map of parameters to associate with the Data Factory Linked Service.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// A `sasTokenLinkedKeyVaultKey` block as defined below. Use this argument to store SAS Token in an existing Key Vault. It needs an existing Key Vault Data Factory Linked Service. A `sasUri` is required.
  final pulumi.Input<LinkedServiceAzureBlobStorageSasTokenLinkedKeyVaultKey?>?
  sasTokenLinkedKeyVaultKey,

  /// The SAS URI. Conflicts with `connectionStringInsecure`, `connectionString` and `serviceEndpoint`.
  final pulumi.Input<String?>? sasUri,
  final pulumi.Input<String?>? serviceEndpoint,
  final pulumi.Input<String?>? servicePrincipalId,
  final pulumi.Input<String?>? servicePrincipalKey,
  final pulumi.Input<
    LinkedServiceAzureBlobStorageServicePrincipalLinkedKeyVaultKey?
  >?
  servicePrincipalLinkedKeyVaultKey,
  final pulumi.Input<String?>? storageKind,
  final pulumi.Input<String?>? tenantId,
  final pulumi.Input<bool?>? useManagedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': ?additionalProperties,
      'annotations': ?annotations,
      'connectionString': ?connectionString,
      'connectionStringInsecure': ?connectionStringInsecure,
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'integrationRuntimeName': ?integrationRuntimeName,
      'keyVaultSasToken':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceAzureBlobStorageKeyVaultSasToken,
            Map<String, dynamic>
          >(keyVaultSasToken, (value) => value.toMap()),
      'name': ?name,
      'parameters': ?parameters,
      'sasTokenLinkedKeyVaultKey':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceAzureBlobStorageSasTokenLinkedKeyVaultKey,
            Map<String, dynamic>
          >(sasTokenLinkedKeyVaultKey, (value) => value.toMap()),
      'sasUri': ?sasUri,
      'serviceEndpoint': ?serviceEndpoint,
      'servicePrincipalId': ?servicePrincipalId,
      'servicePrincipalKey': ?servicePrincipalKey,
      'servicePrincipalLinkedKeyVaultKey':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceAzureBlobStorageServicePrincipalLinkedKeyVaultKey,
            Map<String, dynamic>
          >(servicePrincipalLinkedKeyVaultKey, (value) => value.toMap()),
      'storageKind': ?storageKind,
      'tenantId': ?tenantId,
      'useManagedIdentity': ?useManagedIdentity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalProperties: pulumi.decodeOptionalInput(
        map['additionalProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      connectionStringInsecure: pulumi.decodeOptionalInput(
        map['connectionStringInsecure'],
        pulumi.decodeString,
      ),
      dataFactoryId: pulumi.decodeInput(
        map['dataFactoryId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      integrationRuntimeName: pulumi.decodeOptionalInput(
        map['integrationRuntimeName'],
        pulumi.decodeString,
      ),
      keyVaultSasToken: pulumi.decodeOptionalObjectInput(
        map['keyVaultSasToken'],
        LinkedServiceAzureBlobStorageKeyVaultSasToken.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      sasTokenLinkedKeyVaultKey: pulumi.decodeOptionalObjectInput(
        map['sasTokenLinkedKeyVaultKey'],
        LinkedServiceAzureBlobStorageSasTokenLinkedKeyVaultKey.fromMap,
      ),
      sasUri: pulumi.decodeOptionalInput(map['sasUri'], pulumi.decodeString),
      serviceEndpoint: pulumi.decodeOptionalInput(
        map['serviceEndpoint'],
        pulumi.decodeString,
      ),
      servicePrincipalId: pulumi.decodeOptionalInput(
        map['servicePrincipalId'],
        pulumi.decodeString,
      ),
      servicePrincipalKey: pulumi.decodeOptionalInput(
        map['servicePrincipalKey'],
        pulumi.decodeString,
      ),
      servicePrincipalLinkedKeyVaultKey: pulumi.decodeOptionalObjectInput(
        map['servicePrincipalLinkedKeyVaultKey'],
        LinkedServiceAzureBlobStorageServicePrincipalLinkedKeyVaultKey.fromMap,
      ),
      storageKind: pulumi.decodeOptionalInput(
        map['storageKind'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      useManagedIdentity: pulumi.decodeOptionalInput(
        map['useManagedIdentity'],
        pulumi.decodeBool,
      ),
    );
  }
}
