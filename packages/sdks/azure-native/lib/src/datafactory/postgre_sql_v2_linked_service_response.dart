// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';

/// Linked service for PostgreSQLV2 data source.
class const PostgreSqlV2LinkedServiceResponse({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The authentication type to use. Type: string.
  required final pulumi.Input<dynamic> authenticationType,

  /// The time to wait (in seconds) while trying to execute a command before terminating the attempt and generating an error. Set to zero for infinity. Type: integer.
  final pulumi.Input<dynamic>? commandTimeout,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// The time to wait (in seconds) while trying to establish a connection before terminating the attempt and generating an error. Type: integer.
  final pulumi.Input<dynamic>? connectionTimeout,

  /// Database name for connection. Type: string.
  required final pulumi.Input<dynamic> database,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// Gets or sets the .NET encoding that will be used to encode/decode PostgreSQL string data. Type: string
  final pulumi.Input<dynamic>? encoding,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// When enabled, parameter values are logged when commands are executed. Type: boolean.
  final pulumi.Input<dynamic>? logParameters,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// The Azure key vault secret reference of password in connection string. Type: string.
  final pulumi.Input<AzureKeyVaultSecretReferenceResponse?>? password,

  /// Whether connection pooling should be used. Type: boolean.
  final pulumi.Input<dynamic>? pooling,

  /// The port for the connection. Type: integer.
  final pulumi.Input<dynamic>? port,

  /// Determines the size of the internal buffer uses when reading. Increasing may improve performance if transferring large values from the database. Type: integer.
  final pulumi.Input<dynamic>? readBufferSize,

  /// Sets the schema search path. Type: string.
  final pulumi.Input<dynamic>? schema,

  /// Server name for connection. Type: string.
  required final pulumi.Input<dynamic> server,

  /// Location of a client certificate to be sent to the server. Type: string.
  final pulumi.Input<dynamic>? sslCertificate,

  /// Location of a client key for a client certificate to be sent to the server. Type: string.
  final pulumi.Input<dynamic>? sslKey,

  /// SSL mode for connection. Type: integer. 0: disable, 1:allow, 2: prefer, 3: require, 4: verify-ca, 5: verify-full. Type: integer.
  required final pulumi.Input<dynamic> sslMode,

  /// Password for a key for a client certificate. Type: string.
  final pulumi.Input<dynamic>? sslPassword,

  /// Gets or sets the session timezone. Type: string.
  final pulumi.Input<dynamic>? timezone,

  /// Whether to trust the server certificate without validating it. Type: boolean.
  final pulumi.Input<dynamic>? trustServerCertificate,

  /// Type of linked service.
  /// Expected value is 'PostgreSqlV2'.
  required final pulumi.Input<String> type,

  /// Username for authentication. Type: string.
  required final pulumi.Input<dynamic> username,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'authenticationType': authenticationType,
      'commandTimeout': ?commandTimeout,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'connectionTimeout': ?connectionTimeout,
      'database': database,
      'description': ?description,
      'encoding': ?encoding,
      'encryptedCredential': ?encryptedCredential,
      'logParameters': ?logParameters,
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
      'password':
          ?pulumi.Input.mapOptionalInputValue<
            AzureKeyVaultSecretReferenceResponse,
            Map<String, dynamic>
          >(password, (value) => value.toMap()),
      'pooling': ?pooling,
      'port': ?port,
      'readBufferSize': ?readBufferSize,
      'schema': ?schema,
      'server': server,
      'sslCertificate': ?sslCertificate,
      'sslKey': ?sslKey,
      'sslMode': sslMode,
      'sslPassword': ?sslPassword,
      'timezone': ?timezone,
      'trustServerCertificate': ?trustServerCertificate,
      'type': type,
      'username': username,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
        (value) => value,
      ),
      commandTimeout: pulumi.decodeOptionalInput(
        map['commandTimeout'],
        (value) => value,
      ),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReferenceResponse.fromMap,
      ),
      connectionTimeout: pulumi.decodeOptionalInput(
        map['connectionTimeout'],
        (value) => value,
      ),
      database: pulumi.decodeInput(map['database'], (value) => value),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encoding: pulumi.decodeOptionalInput(map['encoding'], (value) => value),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      logParameters: pulumi.decodeOptionalInput(
        map['logParameters'],
        (value) => value,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
      ),
      password: pulumi.decodeOptionalObjectInput(
        map['password'],
        AzureKeyVaultSecretReferenceResponse.fromMap,
      ),
      pooling: pulumi.decodeOptionalInput(map['pooling'], (value) => value),
      port: pulumi.decodeOptionalInput(map['port'], (value) => value),
      readBufferSize: pulumi.decodeOptionalInput(
        map['readBufferSize'],
        (value) => value,
      ),
      schema: pulumi.decodeOptionalInput(map['schema'], (value) => value),
      server: pulumi.decodeInput(map['server'], (value) => value),
      sslCertificate: pulumi.decodeOptionalInput(
        map['sslCertificate'],
        (value) => value,
      ),
      sslKey: pulumi.decodeOptionalInput(map['sslKey'], (value) => value),
      sslMode: pulumi.decodeInput(map['sslMode'], (value) => value),
      sslPassword: pulumi.decodeOptionalInput(
        map['sslPassword'],
        (value) => value,
      ),
      timezone: pulumi.decodeOptionalInput(map['timezone'], (value) => value),
      trustServerCertificate: pulumi.decodeOptionalInput(
        map['trustServerCertificate'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
