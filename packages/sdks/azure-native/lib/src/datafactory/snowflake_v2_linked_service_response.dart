import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';
import 'secure_string_response.dart';

/// Snowflake linked service.
class SnowflakeV2LinkedServiceResponse {
  /// The account identifier of your Snowflake account, e.g. xy12345.east-us-2.azure
  final pulumi.Input<dynamic> accountIdentifier;

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations;

  /// The type used for authentication. Type: string.
  final pulumi.Input<String?>? authenticationType;

  /// The client ID of the application registered in Azure Active Directory for AADServicePrincipal authentication.
  final pulumi.Input<dynamic>? clientId;

  /// The Azure key vault secret reference of client secret for AADServicePrincipal authentication.
  final pulumi.Input<dynamic>? clientSecret;

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia;

  /// The name of the Snowflake database.
  final pulumi.Input<dynamic> database;

  /// Linked service description.
  final pulumi.Input<String?>? description;

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential;

  /// The host name of the Snowflake account. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? host;

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters;

  /// The Azure key vault secret reference of password in connection string.
  final pulumi.Input<dynamic>? password;

  /// The Azure key vault secret reference of privateKey for KeyPair auth.
  final pulumi.Input<dynamic>? privateKey;

  /// The Azure key vault secret reference of private key password for KeyPair auth with encrypted private key.
  final pulumi.Input<dynamic>? privateKeyPassphrase;

  /// The default access control role to use in the Snowflake session. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? role;

  /// Schema name for connection. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? schema;

  /// The scope of the application registered in Azure Active Directory for AADServicePrincipal authentication.
  final pulumi.Input<dynamic>? scope;

  /// The tenant ID of the application registered in Azure Active Directory for AADServicePrincipal authentication.
  final pulumi.Input<dynamic>? tenantId;

  /// Type of linked service.
  /// Expected value is 'SnowflakeV2'.
  final pulumi.Input<String> type;

  /// Indicates whether to use UTC timezone for timestamp data types. Type: boolean.
  final pulumi.Input<dynamic>? useUtcTimestamps;

  /// The name of the Snowflake user.
  final pulumi.Input<dynamic>? user;

  /// Version of the linked service.
  final pulumi.Input<String?>? version;

  /// The name of the Snowflake warehouse.
  final pulumi.Input<dynamic> warehouse;

  /// Creates a new [SnowflakeV2LinkedServiceResponse].
  /// [accountIdentifier] The account identifier of your Snowflake account, e.g. xy12345.east-us-2.azure
  /// [annotations] List of tags that can be used for describing the linked service.
  /// [authenticationType] The type used for authentication. Type: string.
  /// [clientId] The client ID of the application registered in Azure Active Directory for AADServicePrincipal authentication.
  /// [clientSecret] The Azure key vault secret reference of client secret for AADServicePrincipal authentication.
  /// [connectVia] The integration runtime reference.
  /// [database] The name of the Snowflake database.
  /// [description] Linked service description.
  /// [encryptedCredential] The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  /// [host] The host name of the Snowflake account. Type: string (or Expression with resultType string).
  /// [parameters] Parameters for linked service.
  /// [password] The Azure key vault secret reference of password in connection string.
  /// [privateKey] The Azure key vault secret reference of privateKey for KeyPair auth.
  /// [privateKeyPassphrase] The Azure key vault secret reference of private key password for KeyPair auth with encrypted private key.
  /// [role] The default access control role to use in the Snowflake session. Type: string (or Expression with resultType string).
  /// [schema] Schema name for connection. Type: string (or Expression with resultType string).
  /// [scope] The scope of the application registered in Azure Active Directory for AADServicePrincipal authentication.
  /// [tenantId] The tenant ID of the application registered in Azure Active Directory for AADServicePrincipal authentication.
  /// [type] Type of linked service.
  /// [useUtcTimestamps] Indicates whether to use UTC timezone for timestamp data types. Type: boolean.
  /// [user] The name of the Snowflake user.
  /// [version] Version of the linked service.
  /// [warehouse] The name of the Snowflake warehouse.
  new({
    required this.accountIdentifier,
    this.annotations,
    pulumi.Input<String?>? authenticationType,
    this.clientId,
    this.clientSecret,
    this.connectVia,
    required this.database,
    this.description,
    this.encryptedCredential,
    this.host,
    this.parameters,
    this.password,
    this.privateKey,
    this.privateKeyPassphrase,
    this.role,
    this.schema,
    this.scope,
    this.tenantId,
    required this.type,
    this.useUtcTimestamps,
    this.user,
    this.version,
    required this.warehouse,
  }) : authenticationType =
           authenticationType ?? pulumi.Input.fromValue('Basic');

  /// Typed view of [clientSecret].
  pulumi.Output<SnowflakeV2LinkedServiceResponseClientSecretUnion?>?
  get clientSecretValue => switch (clientSecret) {
    null => null,
    final input =>
      pulumi
          .decodeUnionInput<SnowflakeV2LinkedServiceResponseClientSecretUnion?>(
            input,
            (value) => value == null
                ? null
                : SnowflakeV2LinkedServiceResponseClientSecretUnion.fromValue(
                    value,
                  ),
          ),
  };

  /// Typed view of [password].
  pulumi.Output<SnowflakeV2LinkedServiceResponsePasswordUnion?>?
  get passwordValue => switch (password) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<SnowflakeV2LinkedServiceResponsePasswordUnion?>(
        input,
        (value) => value == null
            ? null
            : SnowflakeV2LinkedServiceResponsePasswordUnion.fromValue(value),
      ),
  };

  /// Typed view of [privateKey].
  pulumi.Output<SnowflakeV2LinkedServiceResponsePrivateKeyUnion?>?
  get privateKeyValue => switch (privateKey) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<SnowflakeV2LinkedServiceResponsePrivateKeyUnion?>(
        input,
        (value) => value == null
            ? null
            : SnowflakeV2LinkedServiceResponsePrivateKeyUnion.fromValue(value),
      ),
  };

  /// Typed view of [privateKeyPassphrase].
  pulumi.Output<SnowflakeV2LinkedServiceResponsePrivateKeyPassphraseUnion?>?
  get privateKeyPassphraseValue => switch (privateKeyPassphrase) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        SnowflakeV2LinkedServiceResponsePrivateKeyPassphraseUnion?
      >(
        input,
        (value) => value == null
            ? null
            : SnowflakeV2LinkedServiceResponsePrivateKeyPassphraseUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountIdentifier': accountIdentifier,
      'annotations': ?annotations,
      'authenticationType': ?authenticationType,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'database': database,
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
      'password': ?password,
      'privateKey': ?privateKey,
      'privateKeyPassphrase': ?privateKeyPassphrase,
      'role': ?role,
      'schema': ?schema,
      'scope': ?scope,
      'tenantId': ?tenantId,
      'type': type,
      'useUtcTimestamps': ?useUtcTimestamps,
      'user': ?user,
      'version': ?version,
      'warehouse': warehouse,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountIdentifier: pulumi.decodeInput(
        map['accountIdentifier'],
        (value) => value,
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptionalInput(map['clientId'], (value) => value),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        (value) => value,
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
      host: pulumi.decodeOptionalInput(map['host'], (value) => value),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
      ),
      password: pulumi.decodeOptionalInput(map['password'], (value) => value),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        (value) => value,
      ),
      privateKeyPassphrase: pulumi.decodeOptionalInput(
        map['privateKeyPassphrase'],
        (value) => value,
      ),
      role: pulumi.decodeOptionalInput(map['role'], (value) => value),
      schema: pulumi.decodeOptionalInput(map['schema'], (value) => value),
      scope: pulumi.decodeOptionalInput(map['scope'], (value) => value),
      tenantId: pulumi.decodeOptionalInput(map['tenantId'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      useUtcTimestamps: pulumi.decodeOptionalInput(
        map['useUtcTimestamps'],
        (value) => value,
      ),
      user: pulumi.decodeOptionalInput(map['user'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      warehouse: pulumi.decodeInput(map['warehouse'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class SnowflakeV2LinkedServiceResponseClientSecretUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SnowflakeV2LinkedServiceResponseClientSecretUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      SnowflakeV2LinkedServiceResponseClientSecretUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      SnowflakeV2LinkedServiceResponseClientSecretUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SnowflakeV2LinkedServiceResponseClientSecretUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SnowflakeV2LinkedServiceResponseClientSecretUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SnowflakeV2LinkedServiceResponseClientSecretUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      SnowflakeV2LinkedServiceResponseClientSecretUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SnowflakeV2LinkedServiceResponseClientSecretUnion discriminator',
    ),
  };
}

final class const SnowflakeV2LinkedServiceResponseClientSecretUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends SnowflakeV2LinkedServiceResponseClientSecretUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SnowflakeV2LinkedServiceResponseClientSecretUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends SnowflakeV2LinkedServiceResponseClientSecretUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class SnowflakeV2LinkedServiceResponsePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SnowflakeV2LinkedServiceResponsePasswordUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      SnowflakeV2LinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      SnowflakeV2LinkedServiceResponsePasswordUnionAsSecureStringResponse(item),
    Map map => pulumi.decodeObject(
      map,
      SnowflakeV2LinkedServiceResponsePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SnowflakeV2LinkedServiceResponsePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SnowflakeV2LinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      SnowflakeV2LinkedServiceResponsePasswordUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SnowflakeV2LinkedServiceResponsePasswordUnion discriminator',
    ),
  };
}

final class const SnowflakeV2LinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends SnowflakeV2LinkedServiceResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SnowflakeV2LinkedServiceResponsePasswordUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends SnowflakeV2LinkedServiceResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class SnowflakeV2LinkedServiceResponsePrivateKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SnowflakeV2LinkedServiceResponsePrivateKeyUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      SnowflakeV2LinkedServiceResponsePrivateKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      SnowflakeV2LinkedServiceResponsePrivateKeyUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SnowflakeV2LinkedServiceResponsePrivateKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SnowflakeV2LinkedServiceResponsePrivateKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SnowflakeV2LinkedServiceResponsePrivateKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      SnowflakeV2LinkedServiceResponsePrivateKeyUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SnowflakeV2LinkedServiceResponsePrivateKeyUnion discriminator',
    ),
  };
}

final class const SnowflakeV2LinkedServiceResponsePrivateKeyUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends SnowflakeV2LinkedServiceResponsePrivateKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SnowflakeV2LinkedServiceResponsePrivateKeyUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends SnowflakeV2LinkedServiceResponsePrivateKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class SnowflakeV2LinkedServiceResponsePrivateKeyPassphraseUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SnowflakeV2LinkedServiceResponsePrivateKeyPassphraseUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      SnowflakeV2LinkedServiceResponsePrivateKeyPassphraseUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      SnowflakeV2LinkedServiceResponsePrivateKeyPassphraseUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SnowflakeV2LinkedServiceResponsePrivateKeyPassphraseUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SnowflakeV2LinkedServiceResponsePrivateKeyPassphraseUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SnowflakeV2LinkedServiceResponsePrivateKeyPassphraseUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      SnowflakeV2LinkedServiceResponsePrivateKeyPassphraseUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SnowflakeV2LinkedServiceResponsePrivateKeyPassphraseUnion discriminator',
    ),
  };
}

final class const SnowflakeV2LinkedServiceResponsePrivateKeyPassphraseUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends SnowflakeV2LinkedServiceResponsePrivateKeyPassphraseUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SnowflakeV2LinkedServiceResponsePrivateKeyPassphraseUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends SnowflakeV2LinkedServiceResponsePrivateKeyPassphraseUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
