import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'credential_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';
import 'secure_string_response.dart';

/// Microsoft Azure Cosmos Database (CosmosDB) linked service.
class const CosmosDbLinkedServiceResponse({
  /// The endpoint of the Azure CosmosDB account. Type: string (or Expression with resultType string)
  final pulumi.Input<dynamic>? accountEndpoint,

  /// The account key of the Azure CosmosDB account. Type: SecureString or AzureKeyVaultSecretReference.
  final pulumi.Input<dynamic>? accountKey,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// Indicates the azure cloud type of the service principle auth. Allowed values are AzurePublic, AzureChina, AzureUsGovernment, AzureGermany. Default value is the data factory regions’ cloud type. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? azureCloudType,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// The connection mode used to access CosmosDB account. Type: string.
  final pulumi.Input<String?>? connectionMode,

  /// The connection string. Type: string, SecureString or AzureKeyVaultSecretReference.
  final pulumi.Input<dynamic>? connectionString,

  /// The credential reference containing authentication information.
  final pulumi.Input<CredentialReferenceResponse?>? credential,

  /// The name of the database. Type: string (or Expression with resultType string)
  final pulumi.Input<dynamic>? database,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// The credential of the service principal object in Azure Active Directory. If servicePrincipalCredentialType is 'ServicePrincipalKey', servicePrincipalCredential can be SecureString or AzureKeyVaultSecretReference. If servicePrincipalCredentialType is 'ServicePrincipalCert', servicePrincipalCredential can only be AzureKeyVaultSecretReference.
  final pulumi.Input<dynamic>? servicePrincipalCredential,

  /// The service principal credential type to use in Server-To-Server authentication. 'ServicePrincipalKey' for key/secret, 'ServicePrincipalCert' for certificate. Type: string.
  final pulumi.Input<dynamic>? servicePrincipalCredentialType,

  /// The client ID of the application in Azure Active Directory used for Server-To-Server authentication. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalId,

  /// The name or ID of the tenant to which the service principal belongs. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? tenant,

  /// Type of linked service.
  /// Expected value is 'CosmosDb'.
  required final pulumi.Input<String> type,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [accountKey].
  pulumi.Output<CosmosDbLinkedServiceResponseAccountKeyUnion?>?
  get accountKeyValue => switch (accountKey) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<CosmosDbLinkedServiceResponseAccountKeyUnion?>(
        input,
        (value) => value == null
            ? null
            : CosmosDbLinkedServiceResponseAccountKeyUnion.fromValue(value),
      ),
  };

  /// Typed view of [servicePrincipalCredential].
  pulumi.Output<CosmosDbLinkedServiceResponseServicePrincipalCredentialUnion?>?
  get servicePrincipalCredentialValue => switch (servicePrincipalCredential) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        CosmosDbLinkedServiceResponseServicePrincipalCredentialUnion?
      >(
        input,
        (value) => value == null
            ? null
            : CosmosDbLinkedServiceResponseServicePrincipalCredentialUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountEndpoint': ?accountEndpoint,
      'accountKey': ?accountKey,
      'annotations': ?annotations,
      'azureCloudType': ?azureCloudType,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'connectionMode': ?connectionMode,
      'connectionString': ?connectionString,
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialReferenceResponse,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'database': ?database,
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
      'servicePrincipalCredential': ?servicePrincipalCredential,
      'servicePrincipalCredentialType': ?servicePrincipalCredentialType,
      'servicePrincipalId': ?servicePrincipalId,
      'tenant': ?tenant,
      'type': type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountEndpoint: pulumi.decodeOptionalInput(
        map['accountEndpoint'],
        (value) => value,
      ),
      accountKey: pulumi.decodeOptionalInput(
        map['accountKey'],
        (value) => value,
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      azureCloudType: pulumi.decodeOptionalInput(
        map['azureCloudType'],
        (value) => value,
      ),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReferenceResponse.fromMap,
      ),
      connectionMode: pulumi.decodeOptionalInput(
        map['connectionMode'],
        pulumi.decodeString,
      ),
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        (value) => value,
      ),
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        CredentialReferenceResponse.fromMap,
      ),
      database: pulumi.decodeOptionalInput(map['database'], (value) => value),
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
      servicePrincipalCredential: pulumi.decodeOptionalInput(
        map['servicePrincipalCredential'],
        (value) => value,
      ),
      servicePrincipalCredentialType: pulumi.decodeOptionalInput(
        map['servicePrincipalCredentialType'],
        (value) => value,
      ),
      servicePrincipalId: pulumi.decodeOptionalInput(
        map['servicePrincipalId'],
        (value) => value,
      ),
      tenant: pulumi.decodeOptionalInput(map['tenant'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class CosmosDbLinkedServiceResponseAccountKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CosmosDbLinkedServiceResponseAccountKeyUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      CosmosDbLinkedServiceResponseAccountKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      CosmosDbLinkedServiceResponseAccountKeyUnionAsSecureStringResponse(item),
    Map map => pulumi.decodeObject(
      map,
      CosmosDbLinkedServiceResponseAccountKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid CosmosDbLinkedServiceResponseAccountKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      CosmosDbLinkedServiceResponseAccountKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      CosmosDbLinkedServiceResponseAccountKeyUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown CosmosDbLinkedServiceResponseAccountKeyUnion discriminator',
    ),
  };
}

final class const CosmosDbLinkedServiceResponseAccountKeyUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends CosmosDbLinkedServiceResponseAccountKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const CosmosDbLinkedServiceResponseAccountKeyUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends CosmosDbLinkedServiceResponseAccountKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class CosmosDbLinkedServiceResponseServicePrincipalCredentialUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CosmosDbLinkedServiceResponseServicePrincipalCredentialUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      CosmosDbLinkedServiceResponseServicePrincipalCredentialUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      CosmosDbLinkedServiceResponseServicePrincipalCredentialUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      CosmosDbLinkedServiceResponseServicePrincipalCredentialUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid CosmosDbLinkedServiceResponseServicePrincipalCredentialUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      CosmosDbLinkedServiceResponseServicePrincipalCredentialUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      CosmosDbLinkedServiceResponseServicePrincipalCredentialUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown CosmosDbLinkedServiceResponseServicePrincipalCredentialUnion discriminator',
    ),
  };
}

final class const CosmosDbLinkedServiceResponseServicePrincipalCredentialUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends CosmosDbLinkedServiceResponseServicePrincipalCredentialUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const CosmosDbLinkedServiceResponseServicePrincipalCredentialUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends CosmosDbLinkedServiceResponseServicePrincipalCredentialUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
