import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'credential_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Azure Function linked service.
class const AzureFunctionLinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// Type of authentication (Required to specify MSI) used to connect to AzureFunction. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? authentication,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// The credential reference containing authentication information.
  final pulumi.Input<CredentialReference?>? credential,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// The endpoint of the Azure Function App. URL will be in the format https://&lt;accountName&gt;.azurewebsites.net. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> functionAppUrl,

  /// Function or Host key for Azure Function App.
  final pulumi.Input<dynamic>? functionKey,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// Allowed token audiences for azure function. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? resourceId,

  /// Type of linked service.
  /// Expected value is 'AzureFunction'.
  required final pulumi.Input<String> type,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [functionKey].
  pulumi.Output<AzureFunctionLinkedServiceFunctionKeyUnion?>?
  get functionKeyValue => switch (functionKey) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<AzureFunctionLinkedServiceFunctionKeyUnion?>(
        input,
        (value) => value == null
            ? null
            : AzureFunctionLinkedServiceFunctionKeyUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'authentication': ?authentication,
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
      'functionAppUrl': functionAppUrl,
      'functionKey': ?functionKey,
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
      'resourceId': ?resourceId,
      'type': type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      authentication: pulumi.decodeOptionalInput(
        map['authentication'],
        (value) => value,
      ),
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
      functionAppUrl: pulumi.decodeInput(
        map['functionAppUrl'],
        (value) => value,
      ),
      functionKey: pulumi.decodeOptionalInput(
        map['functionKey'],
        (value) => value,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class AzureFunctionLinkedServiceFunctionKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureFunctionLinkedServiceFunctionKeyUnion item => item,
    AzureKeyVaultSecretReference item =>
      AzureFunctionLinkedServiceFunctionKeyUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      AzureFunctionLinkedServiceFunctionKeyUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      AzureFunctionLinkedServiceFunctionKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureFunctionLinkedServiceFunctionKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AzureFunctionLinkedServiceFunctionKeyUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => AzureFunctionLinkedServiceFunctionKeyUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AzureFunctionLinkedServiceFunctionKeyUnion discriminator',
    ),
  };
}

final class const AzureFunctionLinkedServiceFunctionKeyUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends AzureFunctionLinkedServiceFunctionKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AzureFunctionLinkedServiceFunctionKeyUnionAsSecureString(
  final SecureString value,
) extends AzureFunctionLinkedServiceFunctionKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
