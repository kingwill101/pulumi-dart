import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'credential_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';
import 'secure_string_response.dart';

/// The azure blob storage linked service.
class const AzureBlobStorageLinkedServiceResponse({
  /// The Azure key vault secret reference of accountKey in connection string.
  final pulumi.Input<AzureKeyVaultSecretReferenceResponse?>? accountKey,

  /// Specify the kind of your storage account. Allowed values are: Storage (general purpose v1), StorageV2 (general purpose v2), BlobStorage, or BlockBlobStorage. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? accountKind,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The type used for authentication. Type: string.
  final pulumi.Input<String?>? authenticationType,

  /// Indicates the azure cloud type of the service principle auth. Allowed values are AzurePublic, AzureChina, AzureUsGovernment, AzureGermany. Default value is the data factory regions’ cloud type. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? azureCloudType,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// The connection string. It is mutually exclusive with sasUri, serviceEndpoint property. Type: string, SecureString or AzureKeyVaultSecretReference.
  final pulumi.Input<dynamic>? connectionString,

  /// Container uri of the Azure Blob Storage resource only support for anonymous access. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? containerUri,

  /// The credential reference containing authentication information.
  final pulumi.Input<CredentialReferenceResponse?>? credential,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// The Azure key vault secret reference of sasToken in sas uri.
  final pulumi.Input<AzureKeyVaultSecretReferenceResponse?>? sasToken,

  /// SAS URI of the Azure Blob Storage resource. It is mutually exclusive with connectionString, serviceEndpoint property. Type: string, SecureString or AzureKeyVaultSecretReference.
  final pulumi.Input<dynamic>? sasUri,

  /// Blob service endpoint of the Azure Blob Storage resource. It is mutually exclusive with connectionString, sasUri property.
  final pulumi.Input<dynamic>? serviceEndpoint,

  /// The ID of the service principal used to authenticate against Azure SQL Data Warehouse. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalId,

  /// The key of the service principal used to authenticate against Azure SQL Data Warehouse.
  final pulumi.Input<dynamic>? servicePrincipalKey,

  /// The name or ID of the tenant to which the service principal belongs. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? tenant,

  /// Type of linked service.
  /// Expected value is 'AzureBlobStorage'.
  required final pulumi.Input<String> type,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [servicePrincipalKey].
  pulumi.Output<AzureBlobStorageLinkedServiceResponseServicePrincipalKeyUnion?>?
  get servicePrincipalKeyValue => switch (servicePrincipalKey) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        AzureBlobStorageLinkedServiceResponseServicePrincipalKeyUnion?
      >(
        input,
        (value) => value == null
            ? null
            : AzureBlobStorageLinkedServiceResponseServicePrincipalKeyUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountKey':
          ?pulumi.Input.mapOptionalInputValue<
            AzureKeyVaultSecretReferenceResponse,
            Map<String, dynamic>
          >(accountKey, (value) => value.toMap()),
      'accountKind': ?accountKind,
      'annotations': ?annotations,
      'authenticationType': ?authenticationType,
      'azureCloudType': ?azureCloudType,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'connectionString': ?connectionString,
      'containerUri': ?containerUri,
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialReferenceResponse,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ParameterSpecificationResponse>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterSpecificationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sasToken':
          ?pulumi.Input.mapOptionalInputValue<
            AzureKeyVaultSecretReferenceResponse,
            Map<String, dynamic>
          >(sasToken, (value) => value.toMap()),
      'sasUri': ?sasUri,
      'serviceEndpoint': ?serviceEndpoint,
      'servicePrincipalId': ?servicePrincipalId,
      'servicePrincipalKey': ?servicePrincipalKey,
      'tenant': ?tenant,
      'type': type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountKey: pulumi.decodeOptionalObjectInput(
        map['accountKey'],
        AzureKeyVaultSecretReferenceResponse.fromMap,
      ),
      accountKind: pulumi.decodeOptionalInput(
        map['accountKind'],
        (value) => value,
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      azureCloudType: pulumi.decodeOptionalInput(
        map['azureCloudType'],
        (value) => value,
      ),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReferenceResponse.fromMap,
      ),
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        (value) => value,
      ),
      containerUri: pulumi.decodeOptionalInput(
        map['containerUri'],
        (value) => value,
      ),
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        CredentialReferenceResponse.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
      ),
      sasToken: pulumi.decodeOptionalObjectInput(
        map['sasToken'],
        AzureKeyVaultSecretReferenceResponse.fromMap,
      ),
      sasUri: pulumi.decodeOptionalInput(map['sasUri'], (value) => value),
      serviceEndpoint: pulumi.decodeOptionalInput(
        map['serviceEndpoint'],
        (value) => value,
      ),
      servicePrincipalId: pulumi.decodeOptionalInput(
        map['servicePrincipalId'],
        (value) => value,
      ),
      servicePrincipalKey: pulumi.decodeOptionalInput(
        map['servicePrincipalKey'],
        (value) => value,
      ),
      tenant: pulumi.decodeOptionalInput(map['tenant'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class AzureBlobStorageLinkedServiceResponseServicePrincipalKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureBlobStorageLinkedServiceResponseServicePrincipalKeyUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      AzureBlobStorageLinkedServiceResponseServicePrincipalKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      AzureBlobStorageLinkedServiceResponseServicePrincipalKeyUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureBlobStorageLinkedServiceResponseServicePrincipalKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureBlobStorageLinkedServiceResponseServicePrincipalKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AzureBlobStorageLinkedServiceResponseServicePrincipalKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      AzureBlobStorageLinkedServiceResponseServicePrincipalKeyUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureBlobStorageLinkedServiceResponseServicePrincipalKeyUnion discriminator',
    ),
  };
}

final class const AzureBlobStorageLinkedServiceResponseServicePrincipalKeyUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends AzureBlobStorageLinkedServiceResponseServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AzureBlobStorageLinkedServiceResponseServicePrincipalKeyUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends AzureBlobStorageLinkedServiceResponseServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
