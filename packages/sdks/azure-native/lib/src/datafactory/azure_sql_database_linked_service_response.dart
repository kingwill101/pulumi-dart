import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'credential_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';
import 'secure_string_response.dart';
import 'sql_always_encrypted_properties_response.dart';

/// Microsoft Azure SQL Database linked service.
class const AzureSqlDatabaseLinkedServiceResponse({
  /// Sql always encrypted properties.
  final pulumi.Input<SqlAlwaysEncryptedPropertiesResponse?>?
  alwaysEncryptedSettings,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The application workload type when connecting to a server, used by recommended version. Possible values are ReadOnly and ReadWrite. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? applicationIntent,

  /// The type used for authentication. Type: string.
  final pulumi.Input<String?>? authenticationType,

  /// Indicates the azure cloud type of the service principle auth. Allowed values are AzurePublic, AzureChina, AzureUsGovernment, AzureGermany. Default value is the data factory regions’ cloud type. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? azureCloudType,

  /// The default wait time (in seconds) before terminating the attempt to execute a command and generating an error, used by recommended version. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? commandTimeout,

  /// The number of re-connections attempted after identifying that there was an idle connection failure, used by recommended version. This must be an integer between 0 and 255. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? connectRetryCount,

  /// The amount of time (in seconds) between each re-connection attempt after identifying that there was an idle connection failure, used by recommended version. This must be an integer between 1 and 60. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? connectRetryInterval,

  /// The length of time (in seconds) to wait for a connection to the server before terminating the attempt and generating an error, used by recommended version. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? connectTimeout,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// The connection string. Type: string, SecureString or AzureKeyVaultSecretReference.
  final pulumi.Input<dynamic>? connectionString,

  /// The credential reference containing authentication information.
  final pulumi.Input<CredentialReferenceResponse?>? credential,

  /// The name of the database, used by recommended version. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? database,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// Indicate whether TLS encryption is required for all data sent between the client and server, used by recommended version. Possible values are true/yes/mandatory, false/no/optional and strict. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? encrypt,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// The name or address of the partner server to connect to if the primary server is down, used by recommended version. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? failoverPartner,

  /// The host name to use when validating the server certificate for the connection. When not specified, the server name from the Data Source is used for certificate validation, used by recommended version. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? hostNameInCertificate,

  /// Indicate whether User ID and Password are specified in the connection (when false) or whether the current Windows account credentials are used for authentication (when true), used by recommended version. Type: Boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? integratedSecurity,

  /// The minimum time, in seconds, for the connection to live in the connection pool before being destroyed, used by recommended version. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? loadBalanceTimeout,

  /// The maximum number of connections allowed in the connection pool for this specific connection string, used by recommended version. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxPoolSize,

  /// The minimum number of connections allowed in the connection pool for this specific connection string, used by recommended version. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? minPoolSize,

  /// If your application is connecting to an AlwaysOn availability group (AG) on different subnets, setting MultiSubnetFailover=true provides faster detection of and connection to the (currently) active server, used by recommended version. Type: Boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? multiSubnetFailover,

  /// When true, an application can maintain multiple active result sets (MARS). When false, an application must process or cancel all result sets from one batch before it can execute any other batch on that connection, used by recommended version. Type: Boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? multipleActiveResultSets,

  /// The size in bytes of the network packets used to communicate with an instance of server, used by recommended version. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? packetSize,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// The Azure key vault secret reference of password in connection string.
  final pulumi.Input<AzureKeyVaultSecretReferenceResponse?>? password,

  /// Indicate whether the connection will be pooled or explicitly opened every time that the connection is requested, used by recommended version. Type: Boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? pooling,

  /// The name or network address of the instance of SQL Server to which to connect, used by recommended version. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? server,

  /// The credential of the service principal object in Azure Active Directory. If servicePrincipalCredentialType is 'ServicePrincipalKey', servicePrincipalCredential can be SecureString or AzureKeyVaultSecretReference. If servicePrincipalCredentialType is 'ServicePrincipalCert', servicePrincipalCredential can only be AzureKeyVaultSecretReference.
  final pulumi.Input<dynamic>? servicePrincipalCredential,

  /// The service principal credential type to use in Server-To-Server authentication. 'ServicePrincipalKey' for key/secret, 'ServicePrincipalCert' for certificate. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalCredentialType,

  /// The ID of the service principal used to authenticate against Azure SQL Database. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalId,

  /// The key of the service principal used to authenticate against Azure SQL Database.
  final pulumi.Input<dynamic>? servicePrincipalKey,

  /// The name or ID of the tenant to which the service principal belongs. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? tenant,

  /// Indicate whether the channel will be encrypted while bypassing walking the certificate chain to validate trust, used by recommended version. Type: Boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? trustServerCertificate,

  /// Type of linked service.
  /// Expected value is 'AzureSqlDatabase'.
  required final pulumi.Input<String> type,

  /// The user name to be used when connecting to server. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? userName,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [servicePrincipalCredential].
  pulumi.Output<
    AzureSqlDatabaseLinkedServiceResponseServicePrincipalCredentialUnion?
  >?
  get servicePrincipalCredentialValue => switch (servicePrincipalCredential) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        AzureSqlDatabaseLinkedServiceResponseServicePrincipalCredentialUnion?
      >(
        input,
        (value) => value == null
            ? null
            : AzureSqlDatabaseLinkedServiceResponseServicePrincipalCredentialUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [servicePrincipalKey].
  pulumi.Output<AzureSqlDatabaseLinkedServiceResponseServicePrincipalKeyUnion?>?
  get servicePrincipalKeyValue => switch (servicePrincipalKey) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        AzureSqlDatabaseLinkedServiceResponseServicePrincipalKeyUnion?
      >(
        input,
        (value) => value == null
            ? null
            : AzureSqlDatabaseLinkedServiceResponseServicePrincipalKeyUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alwaysEncryptedSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SqlAlwaysEncryptedPropertiesResponse,
            Map<String, dynamic>
          >(alwaysEncryptedSettings, (value) => value.toMap()),
      'annotations': ?annotations,
      'applicationIntent': ?applicationIntent,
      'authenticationType': ?authenticationType,
      'azureCloudType': ?azureCloudType,
      'commandTimeout': ?commandTimeout,
      'connectRetryCount': ?connectRetryCount,
      'connectRetryInterval': ?connectRetryInterval,
      'connectTimeout': ?connectTimeout,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'connectionString': ?connectionString,
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialReferenceResponse,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'database': ?database,
      'description': ?description,
      'encrypt': ?encrypt,
      'encryptedCredential': ?encryptedCredential,
      'failoverPartner': ?failoverPartner,
      'hostNameInCertificate': ?hostNameInCertificate,
      'integratedSecurity': ?integratedSecurity,
      'loadBalanceTimeout': ?loadBalanceTimeout,
      'maxPoolSize': ?maxPoolSize,
      'minPoolSize': ?minPoolSize,
      'multiSubnetFailover': ?multiSubnetFailover,
      'multipleActiveResultSets': ?multipleActiveResultSets,
      'packetSize': ?packetSize,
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
      'server': ?server,
      'servicePrincipalCredential': ?servicePrincipalCredential,
      'servicePrincipalCredentialType': ?servicePrincipalCredentialType,
      'servicePrincipalId': ?servicePrincipalId,
      'servicePrincipalKey': ?servicePrincipalKey,
      'tenant': ?tenant,
      'trustServerCertificate': ?trustServerCertificate,
      'type': type,
      'userName': ?userName,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alwaysEncryptedSettings: pulumi.decodeOptionalObjectInput(
        map['alwaysEncryptedSettings'],
        SqlAlwaysEncryptedPropertiesResponse.fromMap,
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      applicationIntent: pulumi.decodeOptionalInput(
        map['applicationIntent'],
        (value) => value,
      ),
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      azureCloudType: pulumi.decodeOptionalInput(
        map['azureCloudType'],
        (value) => value,
      ),
      commandTimeout: pulumi.decodeOptionalInput(
        map['commandTimeout'],
        (value) => value,
      ),
      connectRetryCount: pulumi.decodeOptionalInput(
        map['connectRetryCount'],
        (value) => value,
      ),
      connectRetryInterval: pulumi.decodeOptionalInput(
        map['connectRetryInterval'],
        (value) => value,
      ),
      connectTimeout: pulumi.decodeOptionalInput(
        map['connectTimeout'],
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
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        CredentialReferenceResponse.fromMap,
      ),
      database: pulumi.decodeOptionalInput(map['database'], (value) => value),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encrypt: pulumi.decodeOptionalInput(map['encrypt'], (value) => value),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      failoverPartner: pulumi.decodeOptionalInput(
        map['failoverPartner'],
        (value) => value,
      ),
      hostNameInCertificate: pulumi.decodeOptionalInput(
        map['hostNameInCertificate'],
        (value) => value,
      ),
      integratedSecurity: pulumi.decodeOptionalInput(
        map['integratedSecurity'],
        (value) => value,
      ),
      loadBalanceTimeout: pulumi.decodeOptionalInput(
        map['loadBalanceTimeout'],
        (value) => value,
      ),
      maxPoolSize: pulumi.decodeOptionalInput(
        map['maxPoolSize'],
        (value) => value,
      ),
      minPoolSize: pulumi.decodeOptionalInput(
        map['minPoolSize'],
        (value) => value,
      ),
      multiSubnetFailover: pulumi.decodeOptionalInput(
        map['multiSubnetFailover'],
        (value) => value,
      ),
      multipleActiveResultSets: pulumi.decodeOptionalInput(
        map['multipleActiveResultSets'],
        (value) => value,
      ),
      packetSize: pulumi.decodeOptionalInput(
        map['packetSize'],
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
      server: pulumi.decodeOptionalInput(map['server'], (value) => value),
      servicePrincipalCredential: pulumi.decodeOptionalInput(
        map['servicePrincipalCredential'],
        (value) => value,
      ),
      servicePrincipalCredentialType: pulumi.decodeOptionalInput(
        map['servicePrincipalCredentialType'],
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
      tenant: pulumi.decodeOptionalInput(map['tenant'], (value) => value),
      trustServerCertificate: pulumi.decodeOptionalInput(
        map['trustServerCertificate'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userName: pulumi.decodeOptionalInput(map['userName'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class AzureSqlDatabaseLinkedServiceResponseServicePrincipalCredentialUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureSqlDatabaseLinkedServiceResponseServicePrincipalCredentialUnion item =>
      item,
    AzureKeyVaultSecretReferenceResponse item =>
      AzureSqlDatabaseLinkedServiceResponseServicePrincipalCredentialUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      AzureSqlDatabaseLinkedServiceResponseServicePrincipalCredentialUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureSqlDatabaseLinkedServiceResponseServicePrincipalCredentialUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureSqlDatabaseLinkedServiceResponseServicePrincipalCredentialUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AzureSqlDatabaseLinkedServiceResponseServicePrincipalCredentialUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      AzureSqlDatabaseLinkedServiceResponseServicePrincipalCredentialUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureSqlDatabaseLinkedServiceResponseServicePrincipalCredentialUnion discriminator',
    ),
  };
}

final class const AzureSqlDatabaseLinkedServiceResponseServicePrincipalCredentialUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends AzureSqlDatabaseLinkedServiceResponseServicePrincipalCredentialUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AzureSqlDatabaseLinkedServiceResponseServicePrincipalCredentialUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends AzureSqlDatabaseLinkedServiceResponseServicePrincipalCredentialUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class AzureSqlDatabaseLinkedServiceResponseServicePrincipalKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureSqlDatabaseLinkedServiceResponseServicePrincipalKeyUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      AzureSqlDatabaseLinkedServiceResponseServicePrincipalKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      AzureSqlDatabaseLinkedServiceResponseServicePrincipalKeyUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureSqlDatabaseLinkedServiceResponseServicePrincipalKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureSqlDatabaseLinkedServiceResponseServicePrincipalKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AzureSqlDatabaseLinkedServiceResponseServicePrincipalKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      AzureSqlDatabaseLinkedServiceResponseServicePrincipalKeyUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureSqlDatabaseLinkedServiceResponseServicePrincipalKeyUnion discriminator',
    ),
  };
}

final class const AzureSqlDatabaseLinkedServiceResponseServicePrincipalKeyUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends AzureSqlDatabaseLinkedServiceResponseServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AzureSqlDatabaseLinkedServiceResponseServicePrincipalKeyUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends AzureSqlDatabaseLinkedServiceResponseServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
