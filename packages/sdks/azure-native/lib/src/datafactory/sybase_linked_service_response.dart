import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';
import 'secure_string_response.dart';

/// Linked service for Sybase data source.
class const SybaseLinkedServiceResponse({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// AuthenticationType to be used for connection.
  final pulumi.Input<String?>? authenticationType,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// Database name for connection. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> database,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// Password for authentication.
  final pulumi.Input<dynamic>? password,

  /// Schema name for connection. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? schema,

  /// Server name for connection. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> server,

  /// Type of linked service.
  /// Expected value is 'Sybase'.
  required final pulumi.Input<String> type,

  /// Username for authentication. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? username,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [password].
  pulumi.Output<SybaseLinkedServiceResponsePasswordUnion?>? get passwordValue =>
      switch (password) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<SybaseLinkedServiceResponsePasswordUnion?>(
            input,
            (value) => value == null
                ? null
                : SybaseLinkedServiceResponsePasswordUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'authenticationType': ?authenticationType,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'database': database,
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
      'password': ?password,
      'schema': ?schema,
      'server': server,
      'type': type,
      'username': ?username,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReferenceResponse.fromMap,
      ),
      database: pulumi.decodeInput(map['database'], (value) => value),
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
      password: pulumi.decodeOptionalInput(map['password'], (value) => value),
      schema: pulumi.decodeOptionalInput(map['schema'], (value) => value),
      server: pulumi.decodeInput(map['server'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(map['username'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class SybaseLinkedServiceResponsePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SybaseLinkedServiceResponsePasswordUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      SybaseLinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      SybaseLinkedServiceResponsePasswordUnionAsSecureStringResponse(item),
    Map map => pulumi.decodeObject(
      map,
      SybaseLinkedServiceResponsePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SybaseLinkedServiceResponsePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SybaseLinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      SybaseLinkedServiceResponsePasswordUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SybaseLinkedServiceResponsePasswordUnion discriminator',
    ),
  };
}

final class const SybaseLinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends SybaseLinkedServiceResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SybaseLinkedServiceResponsePasswordUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends SybaseLinkedServiceResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
