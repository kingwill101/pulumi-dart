import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Snowflake linked service.
class SnowflakeV2LinkedService {
  /// The account identifier of your Snowflake account, e.g. xy12345.east-us-2.azure
  final pulumi.Input<dynamic> accountIdentifier;

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations;

  /// The type used for authentication. Type: string.
  final pulumi.Input<dynamic>? authenticationType;

  /// The client ID of the application registered in Azure Active Directory for AADServicePrincipal authentication.
  final pulumi.Input<dynamic>? clientId;

  /// The Azure key vault secret reference of client secret for AADServicePrincipal authentication.
  final pulumi.Input<dynamic>? clientSecret;

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia;

  /// The name of the Snowflake database.
  final pulumi.Input<dynamic> database;

  /// Linked service description.
  final pulumi.Input<String?>? description;

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential;

  /// The host name of the Snowflake account. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? host;

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters;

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

  /// Creates a new [SnowflakeV2LinkedService].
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
    pulumi.Input<dynamic>? authenticationType,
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
  pulumi.Output<SnowflakeV2LinkedServiceClientSecretUnion?>?
  get clientSecretValue => switch (clientSecret) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<SnowflakeV2LinkedServiceClientSecretUnion?>(
        input,
        (value) => value == null
            ? null
            : SnowflakeV2LinkedServiceClientSecretUnion.fromValue(value),
      ),
  };

  /// Typed view of [password].
  pulumi.Output<SnowflakeV2LinkedServicePasswordUnion?>? get passwordValue =>
      switch (password) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<SnowflakeV2LinkedServicePasswordUnion?>(
            input,
            (value) => value == null
                ? null
                : SnowflakeV2LinkedServicePasswordUnion.fromValue(value),
          ),
      };

  /// Typed view of [privateKey].
  pulumi.Output<SnowflakeV2LinkedServicePrivateKeyUnion?>?
  get privateKeyValue => switch (privateKey) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<SnowflakeV2LinkedServicePrivateKeyUnion?>(
        input,
        (value) => value == null
            ? null
            : SnowflakeV2LinkedServicePrivateKeyUnion.fromValue(value),
      ),
  };

  /// Typed view of [privateKeyPassphrase].
  pulumi.Output<SnowflakeV2LinkedServicePrivateKeyPassphraseUnion?>?
  get privateKeyPassphraseValue => switch (privateKeyPassphrase) {
    null => null,
    final input =>
      pulumi
          .decodeUnionInput<SnowflakeV2LinkedServicePrivateKeyPassphraseUnion?>(
            input,
            (value) => value == null
                ? null
                : SnowflakeV2LinkedServicePrivateKeyPassphraseUnion.fromValue(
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
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'database': database,
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'host': ?host,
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
        (value) => value,
      ),
      clientId: pulumi.decodeOptionalInput(map['clientId'], (value) => value),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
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
      host: pulumi.decodeOptionalInput(map['host'], (value) => value),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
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
sealed class SnowflakeV2LinkedServiceClientSecretUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SnowflakeV2LinkedServiceClientSecretUnion item => item,
    AzureKeyVaultSecretReference item =>
      SnowflakeV2LinkedServiceClientSecretUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      SnowflakeV2LinkedServiceClientSecretUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      SnowflakeV2LinkedServiceClientSecretUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SnowflakeV2LinkedServiceClientSecretUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SnowflakeV2LinkedServiceClientSecretUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => SnowflakeV2LinkedServiceClientSecretUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SnowflakeV2LinkedServiceClientSecretUnion discriminator',
    ),
  };
}

final class const SnowflakeV2LinkedServiceClientSecretUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends SnowflakeV2LinkedServiceClientSecretUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SnowflakeV2LinkedServiceClientSecretUnionAsSecureString(
  final SecureString value,
) extends SnowflakeV2LinkedServiceClientSecretUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class SnowflakeV2LinkedServicePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SnowflakeV2LinkedServicePasswordUnion item => item,
    AzureKeyVaultSecretReference item =>
      SnowflakeV2LinkedServicePasswordUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => SnowflakeV2LinkedServicePasswordUnionAsSecureString(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      SnowflakeV2LinkedServicePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SnowflakeV2LinkedServicePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SnowflakeV2LinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => SnowflakeV2LinkedServicePasswordUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SnowflakeV2LinkedServicePasswordUnion discriminator',
    ),
  };
}

final class const SnowflakeV2LinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends SnowflakeV2LinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SnowflakeV2LinkedServicePasswordUnionAsSecureString(
  final SecureString value,
) extends SnowflakeV2LinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class SnowflakeV2LinkedServicePrivateKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SnowflakeV2LinkedServicePrivateKeyUnion item => item,
    AzureKeyVaultSecretReference item =>
      SnowflakeV2LinkedServicePrivateKeyUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item => SnowflakeV2LinkedServicePrivateKeyUnionAsSecureString(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      SnowflakeV2LinkedServicePrivateKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SnowflakeV2LinkedServicePrivateKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SnowflakeV2LinkedServicePrivateKeyUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => SnowflakeV2LinkedServicePrivateKeyUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SnowflakeV2LinkedServicePrivateKeyUnion discriminator',
    ),
  };
}

final class const SnowflakeV2LinkedServicePrivateKeyUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends SnowflakeV2LinkedServicePrivateKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SnowflakeV2LinkedServicePrivateKeyUnionAsSecureString(
  final SecureString value,
) extends SnowflakeV2LinkedServicePrivateKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class SnowflakeV2LinkedServicePrivateKeyPassphraseUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SnowflakeV2LinkedServicePrivateKeyPassphraseUnion item => item,
    AzureKeyVaultSecretReference item =>
      SnowflakeV2LinkedServicePrivateKeyPassphraseUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      SnowflakeV2LinkedServicePrivateKeyPassphraseUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      SnowflakeV2LinkedServicePrivateKeyPassphraseUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SnowflakeV2LinkedServicePrivateKeyPassphraseUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SnowflakeV2LinkedServicePrivateKeyPassphraseUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      SnowflakeV2LinkedServicePrivateKeyPassphraseUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SnowflakeV2LinkedServicePrivateKeyPassphraseUnion discriminator',
    ),
  };
}

final class const SnowflakeV2LinkedServicePrivateKeyPassphraseUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends SnowflakeV2LinkedServicePrivateKeyPassphraseUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SnowflakeV2LinkedServicePrivateKeyPassphraseUnionAsSecureString(
  final SecureString value,
) extends SnowflakeV2LinkedServicePrivateKeyPassphraseUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
