// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';

/// Greenplum Database linked service.
class const GreenplumLinkedServiceResponse({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The authentication type to use. Type: string. Only used for V2.
  final pulumi.Input<String?>? authenticationType,

  /// The time to wait (in seconds) while trying to execute a command before terminating the attempt and generating an error. Set to zero for infinity. Type: integer. Only used for V2.
  final pulumi.Input<dynamic>? commandTimeout,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// An ODBC connection string. Type: string, SecureString or AzureKeyVaultSecretReference.
  final pulumi.Input<dynamic>? connectionString,

  /// The time to wait (in seconds) while trying to establish a connection before terminating the attempt and generating an error. Type: integer. Only used for V2.
  final pulumi.Input<dynamic>? connectionTimeout,

  /// Database name for connection. Type: string. Only used for V2.
  final pulumi.Input<dynamic>? database,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Host name for connection. Type: string. Only used for V2.
  final pulumi.Input<dynamic>? host,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// The port for the connection. Type: integer. Only used for V2.
  final pulumi.Input<dynamic>? port,

  /// The Azure key vault secret reference of password in connection string.
  final pulumi.Input<AzureKeyVaultSecretReferenceResponse?>? pwd,

  /// SSL mode for connection. Type: integer. 0: disable, 1:allow, 2: prefer, 3: require, 4: verify-ca, 5: verify-full. Type: integer. Only used for V2.
  final pulumi.Input<dynamic>? sslMode,

  /// Type of linked service.
  /// Expected value is 'Greenplum'.
  required final pulumi.Input<String> type,

  /// Username for authentication. Type: string. Only used for V2.
  final pulumi.Input<dynamic>? username,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'authenticationType': ?authenticationType,
      'commandTimeout': ?commandTimeout,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'connectionString': ?connectionString,
      'connectionTimeout': ?connectionTimeout,
      'database': ?database,
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'host': ?host,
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
      'port': ?port,
      'pwd':
          ?pulumi.Input.mapOptionalInputValue<
            AzureKeyVaultSecretReferenceResponse,
            Map<String, dynamic>
          >(pwd, (value) => value.toMap()),
      'sslMode': ?sslMode,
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
      commandTimeout: pulumi.decodeOptionalInput(
        map['commandTimeout'],
        (value) => value,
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
      database: pulumi.decodeOptionalInput(map['database'], (value) => value),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptionalInput(map['host'], (value) => value),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
      ),
      port: pulumi.decodeOptionalInput(map['port'], (value) => value),
      pwd: pulumi.decodeOptionalObjectInput(
        map['pwd'],
        AzureKeyVaultSecretReferenceResponse.fromMap,
      ),
      sslMode: pulumi.decodeOptionalInput(map['sslMode'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(map['username'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
