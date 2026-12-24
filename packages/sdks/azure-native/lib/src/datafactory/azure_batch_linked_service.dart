import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'credential_reference.dart';
import 'integration_runtime_reference.dart';
import 'linked_service_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Azure Batch linked service.
class const AzureBatchLinkedService({
  /// The Azure Batch account access key.
  final pulumi.Input<dynamic>? accessKey,

  /// The Azure Batch account name. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> accountName,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The Azure Batch URI. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> batchUri,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// The credential reference containing authentication information.
  final pulumi.Input<CredentialReference?>? credential,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// The Azure Storage linked service reference.
  required final pulumi.Input<LinkedServiceReference> linkedServiceName,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// The Azure Batch pool name. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> poolName,

  /// Type of linked service.
  /// Expected value is 'AzureBatch'.
  required final pulumi.Input<String> type,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [accessKey].
  pulumi.Output<AzureBatchLinkedServiceAccessKeyUnion?>? get accessKeyValue =>
      switch (accessKey) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<AzureBatchLinkedServiceAccessKeyUnion?>(
            input,
            (value) => value == null
                ? null
                : AzureBatchLinkedServiceAccessKeyUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKey': ?accessKey,
      'accountName': accountName,
      'annotations': ?annotations,
      'batchUri': batchUri,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialReference,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'linkedServiceName':
          pulumi.Input.mapInputValue<
            LinkedServiceReference,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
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
      'poolName': poolName,
      'type': type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKey: pulumi.decodeOptionalInput(map['accessKey'], (value) => value),
      accountName: pulumi.decodeInput(map['accountName'], (value) => value),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      batchUri: pulumi.decodeInput(map['batchUri'], (value) => value),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReference.fromMap,
      ),
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        CredentialReference.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      linkedServiceName: pulumi.decodeObjectInput(
        map['linkedServiceName'],
        LinkedServiceReference.fromMap,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      poolName: pulumi.decodeInput(map['poolName'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class AzureBatchLinkedServiceAccessKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureBatchLinkedServiceAccessKeyUnion item => item,
    AzureKeyVaultSecretReference item =>
      AzureBatchLinkedServiceAccessKeyUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => AzureBatchLinkedServiceAccessKeyUnionAsSecureString(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      AzureBatchLinkedServiceAccessKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureBatchLinkedServiceAccessKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AzureBatchLinkedServiceAccessKeyUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => AzureBatchLinkedServiceAccessKeyUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AzureBatchLinkedServiceAccessKeyUnion discriminator',
    ),
  };
}

final class const AzureBatchLinkedServiceAccessKeyUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends AzureBatchLinkedServiceAccessKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AzureBatchLinkedServiceAccessKeyUnionAsSecureString(
  final SecureString value,
) extends AzureBatchLinkedServiceAccessKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
