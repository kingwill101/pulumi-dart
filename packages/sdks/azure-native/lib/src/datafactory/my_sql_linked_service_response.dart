// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';

/// Linked service for MySQL data source.
class const MySqlLinkedServiceResponse({
  /// This allows the special “zero” date value 0000-00-00 to be retrieved from the database. Type: boolean.
  final pulumi.Input<dynamic>? allowZeroDateTime,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// The connection string. Type: string, SecureString or AzureKeyVaultSecretReference.
  final pulumi.Input<dynamic>? connectionString,

  /// The length of time (in seconds) to wait for a connection to the server before terminating the attempt and generating an error. Type: integer.
  final pulumi.Input<dynamic>? connectionTimeout,

  /// True to return DateTime.MinValue for date or datetime columns that have disallowed values. Type: boolean.
  final pulumi.Input<dynamic>? convertZeroDateTime,

  /// Database name for connection. Type: string.
  final pulumi.Input<dynamic>? database,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The version of the MySQL driver. Type: string. V1 or empty for legacy driver, V2 for new driver. V1 can support connection string and property bag, V2 can only support connection string.
  final pulumi.Input<dynamic>? driverVersion,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Determines which column type (if any) should be read as a GUID. Type: string. None: No column types are automatically read as a Guid; Char36: All CHAR(36) columns are read/written as a Guid using lowercase hex with hyphens, which matches UUID.
  final pulumi.Input<dynamic>? guidFormat,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// The Azure key vault secret reference of password in connection string.
  final pulumi.Input<AzureKeyVaultSecretReferenceResponse?>? password,

  /// The port for the connection. Type: integer.
  final pulumi.Input<dynamic>? port,

  /// Server name for connection. Type: string.
  final pulumi.Input<dynamic>? server,

  /// The path to the client’s SSL certificate file in PEM format. SslKey must also be specified. Type: string.
  final pulumi.Input<dynamic>? sslCert,

  /// The path to the client’s SSL private key in PEM format. SslCert must also be specified. Type: string.
  final pulumi.Input<dynamic>? sslKey,

  /// SSL mode for connection. Type: integer. 0: disable, 1: prefer, 2: require, 3: verify-ca, 4: verify-full.
  final pulumi.Input<dynamic>? sslMode,

  /// When set to true, TINYINT(1) values are returned as booleans. Type: bool.
  final pulumi.Input<dynamic>? treatTinyAsBoolean,

  /// Type of linked service.
  /// Expected value is 'MySql'.
  required final pulumi.Input<String> type,

  /// Use system trust store for connection. Type: integer. 0: enable, 1: disable.
  final pulumi.Input<dynamic>? useSystemTrustStore,

  /// Username for authentication. Type: string.
  final pulumi.Input<dynamic>? username,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowZeroDateTime': ?allowZeroDateTime,
      'annotations': ?annotations,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'connectionString': ?connectionString,
      'connectionTimeout': ?connectionTimeout,
      'convertZeroDateTime': ?convertZeroDateTime,
      'database': ?database,
      'description': ?description,
      'driverVersion': ?driverVersion,
      'encryptedCredential': ?encryptedCredential,
      'guidFormat': ?guidFormat,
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
      'port': ?port,
      'server': ?server,
      'sslCert': ?sslCert,
      'sslKey': ?sslKey,
      'sslMode': ?sslMode,
      'treatTinyAsBoolean': ?treatTinyAsBoolean,
      'type': type,
      'useSystemTrustStore': ?useSystemTrustStore,
      'username': ?username,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowZeroDateTime: pulumi.decodeOptionalInput(
        map['allowZeroDateTime'],
        (value) => value,
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReferenceResponse.fromMap,
      ),
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        (value) => value,
      ),
      connectionTimeout: pulumi.decodeOptionalInput(
        map['connectionTimeout'],
        (value) => value,
      ),
      convertZeroDateTime: pulumi.decodeOptionalInput(
        map['convertZeroDateTime'],
        (value) => value,
      ),
      database: pulumi.decodeOptionalInput(map['database'], (value) => value),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      driverVersion: pulumi.decodeOptionalInput(
        map['driverVersion'],
        (value) => value,
      ),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      guidFormat: pulumi.decodeOptionalInput(
        map['guidFormat'],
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
      port: pulumi.decodeOptionalInput(map['port'], (value) => value),
      server: pulumi.decodeOptionalInput(map['server'], (value) => value),
      sslCert: pulumi.decodeOptionalInput(map['sslCert'], (value) => value),
      sslKey: pulumi.decodeOptionalInput(map['sslKey'], (value) => value),
      sslMode: pulumi.decodeOptionalInput(map['sslMode'], (value) => value),
      treatTinyAsBoolean: pulumi.decodeOptionalInput(
        map['treatTinyAsBoolean'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      useSystemTrustStore: pulumi.decodeOptionalInput(
        map['useSystemTrustStore'],
        (value) => value,
      ),
      username: pulumi.decodeOptionalInput(map['username'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
