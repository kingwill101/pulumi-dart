import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Linked service for Teradata data source.
class const TeradataLinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// AuthenticationType to be used for connection.
  final pulumi.Input<dynamic>? authenticationType,

  /// The character set to use for the connection. Type: string (or Expression with resultType string). Only applied for version 2.0.
  final pulumi.Input<dynamic>? characterSet,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Teradata ODBC connection string. Type: string, SecureString or AzureKeyVaultSecretReference. Only applied for version 1.0.
  final pulumi.Input<dynamic>? connectionString,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// The port numbers when connecting to server through HTTPS/TLS connections. Type: integer (or Expression with resultType integer). Only applied for version 2.0.
  final pulumi.Input<dynamic>? httpsPortNumber,

  /// The maximum size of the response buffer for SQL requests, in bytes. Type: integer. Only applied for version 2.0.
  final pulumi.Input<dynamic>? maxRespSize,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// Password for authentication.
  final pulumi.Input<dynamic>? password,

  /// The port numbers when connecting to server through non HTTPS/TLS connections. Type: integer (or Expression with resultType integer). Only used for V2. Only applied for version 2.0.
  final pulumi.Input<dynamic>? portNumber,

  /// Server name for connection. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? server,

  /// SSL mode for connection. Valid values including: “Disable”, “Allow”, “Prefer”, “Require”, “Verify-CA”, “Verify-Full”. Default value is “Verify-Full”. Type: string (or Expression with resultType string). Only applied for version 2.0.
  final pulumi.Input<dynamic>? sslMode,

  /// Type of linked service.
  /// Expected value is 'Teradata'.
  required final pulumi.Input<String> type,

  /// Specifies whether to encrypt all communication with the Teradata database. Allowed values are 0 or 1. This setting will be ignored for HTTPS/TLS connections. Type: integer (or Expression with resultType integer). Only applied for version 2.0.
  final pulumi.Input<dynamic>? useDataEncryption,

  /// Username for authentication. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? username,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [password].
  pulumi.Output<TeradataLinkedServicePasswordUnion?>? get passwordValue =>
      switch (password) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<TeradataLinkedServicePasswordUnion?>(
            input,
            (value) => value == null
                ? null
                : TeradataLinkedServicePasswordUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'authenticationType': ?authenticationType,
      'characterSet': ?characterSet,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'connectionString': ?connectionString,
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'httpsPortNumber': ?httpsPortNumber,
      'maxRespSize': ?maxRespSize,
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
      'portNumber': ?portNumber,
      'server': ?server,
      'sslMode': ?sslMode,
      'type': type,
      'useDataEncryption': ?useDataEncryption,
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
      characterSet: pulumi.decodeOptionalInput(
        map['characterSet'],
        (value) => value,
      ),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReference.fromMap,
      ),
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        (value) => value,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      httpsPortNumber: pulumi.decodeOptionalInput(
        map['httpsPortNumber'],
        (value) => value,
      ),
      maxRespSize: pulumi.decodeOptionalInput(
        map['maxRespSize'],
        (value) => value,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      password: pulumi.decodeOptionalInput(map['password'], (value) => value),
      portNumber: pulumi.decodeOptionalInput(
        map['portNumber'],
        (value) => value,
      ),
      server: pulumi.decodeOptionalInput(map['server'], (value) => value),
      sslMode: pulumi.decodeOptionalInput(map['sslMode'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      useDataEncryption: pulumi.decodeOptionalInput(
        map['useDataEncryption'],
        (value) => value,
      ),
      username: pulumi.decodeOptionalInput(map['username'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class TeradataLinkedServicePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    TeradataLinkedServicePasswordUnion item => item,
    AzureKeyVaultSecretReference item =>
      TeradataLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => TeradataLinkedServicePasswordUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      TeradataLinkedServicePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid TeradataLinkedServicePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      TeradataLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => TeradataLinkedServicePasswordUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown TeradataLinkedServicePasswordUnion discriminator',
    ),
  };
}

final class const TeradataLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends TeradataLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const TeradataLinkedServicePasswordUnionAsSecureString(
  final SecureString value,
) extends TeradataLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
