import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Linked service for Sybase data source.
class const SybaseLinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// AuthenticationType to be used for connection.
  final pulumi.Input<dynamic>? authenticationType,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Database name for connection. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> database,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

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
  pulumi.Output<SybaseLinkedServicePasswordUnion?>? get passwordValue =>
      switch (password) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<SybaseLinkedServicePasswordUnion?>(
            input,
            (value) => value == null
                ? null
                : SybaseLinkedServicePasswordUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'authenticationType': ?authenticationType,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'database': database,
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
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
        (value) => value,
      ),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReference.fromMap,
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
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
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
sealed class SybaseLinkedServicePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SybaseLinkedServicePasswordUnion item => item,
    AzureKeyVaultSecretReference item =>
      SybaseLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => SybaseLinkedServicePasswordUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      SybaseLinkedServicePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SybaseLinkedServicePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SybaseLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => SybaseLinkedServicePasswordUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SybaseLinkedServicePasswordUnion discriminator',
    ),
  };
}

final class const SybaseLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends SybaseLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SybaseLinkedServicePasswordUnionAsSecureString(
  final SecureString value,
) extends SybaseLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
