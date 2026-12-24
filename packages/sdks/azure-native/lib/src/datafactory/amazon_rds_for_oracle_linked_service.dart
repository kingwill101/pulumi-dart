import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// AmazonRdsForOracle database. This linked service has supported version property. The Version 1.0 is scheduled for deprecation while your pipeline will continue to run after EOL but without any bug fix or new features.
class const AmazonRdsForOracleLinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// Authentication type for connecting to the AmazonRdsForOracle database. Only used for Version 2.0.
  final pulumi.Input<dynamic>? authenticationType,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// The connection string. Type: string, SecureString or AzureKeyVaultSecretReference. Only used for Version 1.0.
  final pulumi.Input<dynamic>? connectionString,

  /// Specifies the desired data integrity behavior when this client connects to a server. Supported values are accepted, rejected, requested or required, default value is required. Type: string. Only used for Version 2.0.
  final pulumi.Input<dynamic>? cryptoChecksumClient,

  /// Specifies the crypto-checksum algorithms that client can use. Supported values are SHA1, SHA256, SHA384, SHA512, default value is (SHA512). Type: string. Only used for Version 2.0.
  final pulumi.Input<dynamic>? cryptoChecksumTypesClient,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// Specifies whether to use bulk copy or batch insert when loading data into the database, default value is true. Type: boolean. Only used for Version 2.0.
  final pulumi.Input<dynamic>? enableBulkLoad,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Specifies the encryption client behavior. Supported values are accepted, rejected, requested or required, default value is required. Type: string. Only used for Version 2.0.
  final pulumi.Input<dynamic>? encryptionClient,

  /// Specifies the encryption algorithms that client can use. Supported values are AES128, AES192, AES256, 3DES112, 3DES168, default value is (AES256). Type: string. Only used for Version 2.0.
  final pulumi.Input<dynamic>? encryptionTypesClient,

  /// Specifies the number of bytes that the driver allocates to fetch the data in one database round-trip, default value is 10485760. Type: integer. Only used for Version 2.0.
  final pulumi.Input<dynamic>? fetchSize,

  /// Specifies whether the driver returns column value with the TIMESTAMP WITH TIME ZONE data type as DateTime or string. This setting is ignored if supportV1DataTypes is not true, default value is true. Type: boolean. Only used for Version 2.0.
  final pulumi.Input<dynamic>? fetchTswtzAsTimestamp,

  /// Specifies the amount that the source initially fetches for LOB columns, default value is 0. Type: integer. Only used for Version 2.0.
  final pulumi.Input<dynamic>? initialLobFetchSize,

  /// Specifies a command that is issued immediately after connecting to the database to manage session settings. Type: string. Only used for Version 2.0.
  final pulumi.Input<dynamic>? initializationString,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// The Azure key vault secret reference of password in connection string.
  final pulumi.Input<dynamic>? password,

  /// The location of AmazonRdsForOracle database you want to connect to, the supported forms include connector descriptor, Easy Connect (Plus) Naming and Oracle Net Services Name (Only self-hosted IR). Type: string. Only used for Version 2.0.
  final pulumi.Input<dynamic>? server,

  /// Specifies the number of cursors or statements to be cached for each database connection, default value is 0. Type: integer. Only used for Version 2.0.
  final pulumi.Input<dynamic>? statementCacheSize,

  /// Specifies whether to use the Version 1.0 data type mappings. Do not set this to true unless you want to keep backward compatibility with Version 1.0's data type mappings, default value is false. Type: boolean. Only used for Version 2.0.
  final pulumi.Input<dynamic>? supportV1DataTypes,

  /// Type of linked service.
  /// Expected value is 'AmazonRdsForOracle'.
  required final pulumi.Input<String> type,

  /// The AmazonRdsForOracle database username. Type: string. Only used for Version 2.0.
  final pulumi.Input<dynamic>? username,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [password].
  pulumi.Output<AmazonRdsForOracleLinkedServicePasswordUnion?>?
  get passwordValue => switch (password) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<AmazonRdsForOracleLinkedServicePasswordUnion?>(
        input,
        (value) => value == null
            ? null
            : AmazonRdsForOracleLinkedServicePasswordUnion.fromValue(value),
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
      'connectionString': ?connectionString,
      'cryptoChecksumClient': ?cryptoChecksumClient,
      'cryptoChecksumTypesClient': ?cryptoChecksumTypesClient,
      'description': ?description,
      'enableBulkLoad': ?enableBulkLoad,
      'encryptedCredential': ?encryptedCredential,
      'encryptionClient': ?encryptionClient,
      'encryptionTypesClient': ?encryptionTypesClient,
      'fetchSize': ?fetchSize,
      'fetchTswtzAsTimestamp': ?fetchTswtzAsTimestamp,
      'initialLobFetchSize': ?initialLobFetchSize,
      'initializationString': ?initializationString,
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
      'server': ?server,
      'statementCacheSize': ?statementCacheSize,
      'supportV1DataTypes': ?supportV1DataTypes,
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
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        (value) => value,
      ),
      cryptoChecksumClient: pulumi.decodeOptionalInput(
        map['cryptoChecksumClient'],
        (value) => value,
      ),
      cryptoChecksumTypesClient: pulumi.decodeOptionalInput(
        map['cryptoChecksumTypesClient'],
        (value) => value,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enableBulkLoad: pulumi.decodeOptionalInput(
        map['enableBulkLoad'],
        (value) => value,
      ),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      encryptionClient: pulumi.decodeOptionalInput(
        map['encryptionClient'],
        (value) => value,
      ),
      encryptionTypesClient: pulumi.decodeOptionalInput(
        map['encryptionTypesClient'],
        (value) => value,
      ),
      fetchSize: pulumi.decodeOptionalInput(map['fetchSize'], (value) => value),
      fetchTswtzAsTimestamp: pulumi.decodeOptionalInput(
        map['fetchTswtzAsTimestamp'],
        (value) => value,
      ),
      initialLobFetchSize: pulumi.decodeOptionalInput(
        map['initialLobFetchSize'],
        (value) => value,
      ),
      initializationString: pulumi.decodeOptionalInput(
        map['initializationString'],
        (value) => value,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      password: pulumi.decodeOptionalInput(map['password'], (value) => value),
      server: pulumi.decodeOptionalInput(map['server'], (value) => value),
      statementCacheSize: pulumi.decodeOptionalInput(
        map['statementCacheSize'],
        (value) => value,
      ),
      supportV1DataTypes: pulumi.decodeOptionalInput(
        map['supportV1DataTypes'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(map['username'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class AmazonRdsForOracleLinkedServicePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AmazonRdsForOracleLinkedServicePasswordUnion item => item,
    AzureKeyVaultSecretReference item =>
      AmazonRdsForOracleLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      AmazonRdsForOracleLinkedServicePasswordUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      AmazonRdsForOracleLinkedServicePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AmazonRdsForOracleLinkedServicePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AmazonRdsForOracleLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      AmazonRdsForOracleLinkedServicePasswordUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AmazonRdsForOracleLinkedServicePasswordUnion discriminator',
    ),
  };
}

final class const AmazonRdsForOracleLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends AmazonRdsForOracleLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AmazonRdsForOracleLinkedServicePasswordUnionAsSecureString(
  final SecureString value,
) extends AmazonRdsForOracleLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
