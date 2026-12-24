import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Azure ML Studio Web Service linked service.
class const AzureMLLinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The API key for accessing the Azure ML model endpoint.
  required final pulumi.Input<dynamic> apiKey,

  /// Type of authentication (Required to specify MSI) used to connect to AzureML. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? authentication,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// The Batch Execution REST URL for an Azure ML Studio Web Service endpoint. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> mlEndpoint,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// The ID of the service principal used to authenticate against the ARM-based updateResourceEndpoint of an Azure ML Studio web service. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalId,

  /// The key of the service principal used to authenticate against the ARM-based updateResourceEndpoint of an Azure ML Studio web service.
  final pulumi.Input<dynamic>? servicePrincipalKey,

  /// The name or ID of the tenant to which the service principal belongs. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? tenant,

  /// Type of linked service.
  /// Expected value is 'AzureML'.
  required final pulumi.Input<String> type,

  /// The Update Resource REST URL for an Azure ML Studio Web Service endpoint. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? updateResourceEndpoint,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [apiKey].
  pulumi.Output<AzureMLLinkedServiceApiKeyUnion> get apiKeyValue =>
      pulumi.decodeUnionInput<AzureMLLinkedServiceApiKeyUnion>(
        apiKey,
        AzureMLLinkedServiceApiKeyUnion.fromValue,
      );

  /// Typed view of [servicePrincipalKey].
  pulumi.Output<AzureMLLinkedServiceServicePrincipalKeyUnion?>?
  get servicePrincipalKeyValue => switch (servicePrincipalKey) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<AzureMLLinkedServiceServicePrincipalKeyUnion?>(
        input,
        (value) => value == null
            ? null
            : AzureMLLinkedServiceServicePrincipalKeyUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'apiKey': apiKey,
      'authentication': ?authentication,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'mlEndpoint': mlEndpoint,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ParameterSpecification>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'servicePrincipalId': ?servicePrincipalId,
      'servicePrincipalKey': ?servicePrincipalKey,
      'tenant': ?tenant,
      'type': type,
      'updateResourceEndpoint': ?updateResourceEndpoint,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      apiKey: pulumi.decodeInput(map['apiKey'], (value) => value),
      authentication: pulumi.decodeOptionalInput(
        map['authentication'],
        (value) => value,
      ),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReference.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      mlEndpoint: pulumi.decodeInput(map['mlEndpoint'], (value) => value),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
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
      updateResourceEndpoint: pulumi.decodeOptionalInput(
        map['updateResourceEndpoint'],
        (value) => value,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class AzureMLLinkedServiceApiKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureMLLinkedServiceApiKeyUnion item => item,
    AzureKeyVaultSecretReference item =>
      AzureMLLinkedServiceApiKeyUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => AzureMLLinkedServiceApiKeyUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      AzureMLLinkedServiceApiKeyUnion.fromMap,
    ),
    _ => throw FormatException('Invalid AzureMLLinkedServiceApiKeyUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AzureMLLinkedServiceApiKeyUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => AzureMLLinkedServiceApiKeyUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AzureMLLinkedServiceApiKeyUnion discriminator',
    ),
  };
}

final class const AzureMLLinkedServiceApiKeyUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends AzureMLLinkedServiceApiKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AzureMLLinkedServiceApiKeyUnionAsSecureString(
  final SecureString value,
) extends AzureMLLinkedServiceApiKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class AzureMLLinkedServiceServicePrincipalKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureMLLinkedServiceServicePrincipalKeyUnion item => item,
    AzureKeyVaultSecretReference item =>
      AzureMLLinkedServiceServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      AzureMLLinkedServiceServicePrincipalKeyUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      AzureMLLinkedServiceServicePrincipalKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureMLLinkedServiceServicePrincipalKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AzureMLLinkedServiceServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      AzureMLLinkedServiceServicePrincipalKeyUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureMLLinkedServiceServicePrincipalKeyUnion discriminator',
    ),
  };
}

final class const AzureMLLinkedServiceServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends AzureMLLinkedServiceServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AzureMLLinkedServiceServicePrincipalKeyUnionAsSecureString(
  final SecureString value,
) extends AzureMLLinkedServiceServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
