import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'credential_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Azure PostgreSQL linked service.
class const AzurePostgreSqlLinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// Indicates the azure cloud type of the service principle auth. Allowed values are AzurePublic, AzureChina, AzureUsGovernment, AzureGermany. Default value is the data factory regions’ cloud type. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? azureCloudType,

  /// The time to wait (in seconds) while trying to execute a command before terminating the attempt and generating an error. Set to zero for infinity. Type: integer.
  final pulumi.Input<dynamic>? commandTimeout,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// An ODBC connection string. Type: string, SecureString or AzureKeyVaultSecretReference.
  final pulumi.Input<dynamic>? connectionString,

  /// The credential reference containing authentication information.
  final pulumi.Input<CredentialReference?>? credential,

  /// Database name for connection. Type: string.
  final pulumi.Input<dynamic>? database,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// Gets or sets the .NET encoding that will be used to encode/decode PostgreSQL string data. Type: string
  final pulumi.Input<dynamic>? encoding,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// The Azure key vault secret reference of password in connection string.
  final pulumi.Input<AzureKeyVaultSecretReference?>? password,

  /// The port for the connection. Type: integer.
  final pulumi.Input<dynamic>? port,

  /// Determines the size of the internal buffer uses when reading. Increasing may improve performance if transferring large values from the database. Type: integer.
  final pulumi.Input<dynamic>? readBufferSize,

  /// Server name for connection. Type: string.
  final pulumi.Input<dynamic>? server,

  /// The service principal credential type to use in Server-To-Server authentication. 'ServicePrincipalKey' for key/secret, 'ServicePrincipalCert' for certificate. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalCredentialType,

  /// Specify the base64 encoded certificate of your application registered in Azure Active Directory. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalEmbeddedCert,

  /// Specify the password of your certificate if your certificate has a password and you are using AadServicePrincipal authentication. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalEmbeddedCertPassword,

  /// The ID of the service principal used to authenticate against Azure Database for PostgreSQL Flexible server. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalId,

  /// The key of the service principal used to authenticate against Azure Database for PostgreSQL Flexible server.
  final pulumi.Input<dynamic>? servicePrincipalKey,

  /// SSL mode for connection. Type: integer. 0: disable, 1:allow, 2: prefer, 3: require, 4: verify-ca, 5: verify-full. Type: integer.
  final pulumi.Input<dynamic>? sslMode,

  /// The name or ID of the tenant to which the service principal belongs. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? tenant,

  /// The time to wait (in seconds) while trying to establish a connection before terminating the attempt and generating an error. Type: integer.
  final pulumi.Input<dynamic>? timeout,

  /// Gets or sets the session timezone. Type: string.
  final pulumi.Input<dynamic>? timezone,

  /// Whether to trust the server certificate without validating it. Type: boolean.
  final pulumi.Input<dynamic>? trustServerCertificate,

  /// Type of linked service.
  /// Expected value is 'AzurePostgreSql'.
  required final pulumi.Input<String> type,

  /// Username for authentication. Type: string.
  final pulumi.Input<dynamic>? username,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [servicePrincipalEmbeddedCert].
  pulumi.Output<AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertUnion?>?
  get servicePrincipalEmbeddedCertValue => switch (servicePrincipalEmbeddedCert) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertUnion?
      >(
        input,
        (value) => value == null
            ? null
            : AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [servicePrincipalEmbeddedCertPassword].
  pulumi.Output<
    AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertPasswordUnion?
  >?
  get servicePrincipalEmbeddedCertPasswordValue =>
      switch (servicePrincipalEmbeddedCertPassword) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<
            AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertPasswordUnion?
          >(
            input,
            (value) => value == null
                ? null
                : AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertPasswordUnion.fromValue(
                    value,
                  ),
          ),
      };

  /// Typed view of [servicePrincipalKey].
  pulumi.Output<AzurePostgreSqlLinkedServiceServicePrincipalKeyUnion?>?
  get servicePrincipalKeyValue => switch (servicePrincipalKey) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        AzurePostgreSqlLinkedServiceServicePrincipalKeyUnion?
      >(
        input,
        (value) => value == null
            ? null
            : AzurePostgreSqlLinkedServiceServicePrincipalKeyUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'azureCloudType': ?azureCloudType,
      'commandTimeout': ?commandTimeout,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'connectionString': ?connectionString,
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialReference,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'database': ?database,
      'description': ?description,
      'encoding': ?encoding,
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
      'password':
          ?pulumi.Input.mapOptionalInputValue<
            AzureKeyVaultSecretReference,
            Map<String, dynamic>
          >(password, (value) => value.toMap()),
      'port': ?port,
      'readBufferSize': ?readBufferSize,
      'server': ?server,
      'servicePrincipalCredentialType': ?servicePrincipalCredentialType,
      'servicePrincipalEmbeddedCert': ?servicePrincipalEmbeddedCert,
      'servicePrincipalEmbeddedCertPassword':
          ?servicePrincipalEmbeddedCertPassword,
      'servicePrincipalId': ?servicePrincipalId,
      'servicePrincipalKey': ?servicePrincipalKey,
      'sslMode': ?sslMode,
      'tenant': ?tenant,
      'timeout': ?timeout,
      'timezone': ?timezone,
      'trustServerCertificate': ?trustServerCertificate,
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
      azureCloudType: pulumi.decodeOptionalInput(
        map['azureCloudType'],
        (value) => value,
      ),
      commandTimeout: pulumi.decodeOptionalInput(
        map['commandTimeout'],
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
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        CredentialReference.fromMap,
      ),
      database: pulumi.decodeOptionalInput(map['database'], (value) => value),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encoding: pulumi.decodeOptionalInput(map['encoding'], (value) => value),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      password: pulumi.decodeOptionalObjectInput(
        map['password'],
        AzureKeyVaultSecretReference.fromMap,
      ),
      port: pulumi.decodeOptionalInput(map['port'], (value) => value),
      readBufferSize: pulumi.decodeOptionalInput(
        map['readBufferSize'],
        (value) => value,
      ),
      server: pulumi.decodeOptionalInput(map['server'], (value) => value),
      servicePrincipalCredentialType: pulumi.decodeOptionalInput(
        map['servicePrincipalCredentialType'],
        (value) => value,
      ),
      servicePrincipalEmbeddedCert: pulumi.decodeOptionalInput(
        map['servicePrincipalEmbeddedCert'],
        (value) => value,
      ),
      servicePrincipalEmbeddedCertPassword: pulumi.decodeOptionalInput(
        map['servicePrincipalEmbeddedCertPassword'],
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
      sslMode: pulumi.decodeOptionalInput(map['sslMode'], (value) => value),
      tenant: pulumi.decodeOptionalInput(map['tenant'], (value) => value),
      timeout: pulumi.decodeOptionalInput(map['timeout'], (value) => value),
      timezone: pulumi.decodeOptionalInput(map['timezone'], (value) => value),
      trustServerCertificate: pulumi.decodeOptionalInput(
        map['trustServerCertificate'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(map['username'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertUnion item => item,
    AzureKeyVaultSecretReference item =>
      AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertUnionAsSecureString(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertUnion discriminator',
    ),
  };
}

final class const AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertUnionAsSecureString(
  final SecureString value,
) extends AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertPasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertPasswordUnion
    item =>
      item,
    AzureKeyVaultSecretReference item =>
      AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsSecureString(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertPasswordUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertPasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertPasswordUnion discriminator',
    ),
  };
}

final class const AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends
    AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertPasswordUnionAsSecureString(
  final SecureString value,
) extends
    AzurePostgreSqlLinkedServiceServicePrincipalEmbeddedCertPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class AzurePostgreSqlLinkedServiceServicePrincipalKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzurePostgreSqlLinkedServiceServicePrincipalKeyUnion item => item,
    AzureKeyVaultSecretReference item =>
      AzurePostgreSqlLinkedServiceServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      AzurePostgreSqlLinkedServiceServicePrincipalKeyUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      AzurePostgreSqlLinkedServiceServicePrincipalKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzurePostgreSqlLinkedServiceServicePrincipalKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AzurePostgreSqlLinkedServiceServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      AzurePostgreSqlLinkedServiceServicePrincipalKeyUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzurePostgreSqlLinkedServiceServicePrincipalKeyUnion discriminator',
    ),
  };
}

final class const AzurePostgreSqlLinkedServiceServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends AzurePostgreSqlLinkedServiceServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AzurePostgreSqlLinkedServiceServicePrincipalKeyUnionAsSecureString(
  final SecureString value,
) extends AzurePostgreSqlLinkedServiceServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
