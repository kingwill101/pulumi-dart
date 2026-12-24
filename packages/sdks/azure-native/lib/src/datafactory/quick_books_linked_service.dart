import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// QuickBooks server linked service. This linked service has supported version property. The Version 1.0 is scheduled for deprecation while your pipeline will continue to run after EOL but without any bug fix or new features.
class const QuickBooksLinkedService({
  /// The access token for OAuth 2.0 authentication.
  final pulumi.Input<dynamic>? accessToken,

  /// The access token secret is deprecated for OAuth 1.0 authentication. Only used for version 1.0.
  final pulumi.Input<dynamic>? accessTokenSecret,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The company ID of the QuickBooks company to authorize.
  final pulumi.Input<dynamic>? companyId,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Properties used to connect to QuickBooks. It is mutually exclusive with any other properties in the linked service. Type: object.
  final pulumi.Input<dynamic>? connectionProperties,

  /// The consumer key for OAuth 2.0 authentication.
  final pulumi.Input<dynamic>? consumerKey,

  /// The consumer secret for OAuth 2.0 authentication.
  final pulumi.Input<dynamic>? consumerSecret,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// The endpoint of the QuickBooks server. (i.e. quickbooks.api.intuit.com)
  final pulumi.Input<dynamic>? endpoint,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// The refresh token for OAuth 2.0 authentication.
  final pulumi.Input<dynamic>? refreshToken,

  /// Type of linked service.
  /// Expected value is 'QuickBooks'.
  required final pulumi.Input<String> type,

  /// Specifies whether the data source endpoints are encrypted using HTTPS. The default value is true. Only used for version 1.0.
  final pulumi.Input<dynamic>? useEncryptedEndpoints,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [accessToken].
  pulumi.Output<QuickBooksLinkedServiceAccessTokenUnion?>?
  get accessTokenValue => switch (accessToken) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<QuickBooksLinkedServiceAccessTokenUnion?>(
        input,
        (value) => value == null
            ? null
            : QuickBooksLinkedServiceAccessTokenUnion.fromValue(value),
      ),
  };

  /// Typed view of [accessTokenSecret].
  pulumi.Output<QuickBooksLinkedServiceAccessTokenSecretUnion?>?
  get accessTokenSecretValue => switch (accessTokenSecret) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<QuickBooksLinkedServiceAccessTokenSecretUnion?>(
        input,
        (value) => value == null
            ? null
            : QuickBooksLinkedServiceAccessTokenSecretUnion.fromValue(value),
      ),
  };

  /// Typed view of [consumerSecret].
  pulumi.Output<QuickBooksLinkedServiceConsumerSecretUnion?>?
  get consumerSecretValue => switch (consumerSecret) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<QuickBooksLinkedServiceConsumerSecretUnion?>(
        input,
        (value) => value == null
            ? null
            : QuickBooksLinkedServiceConsumerSecretUnion.fromValue(value),
      ),
  };

  /// Typed view of [refreshToken].
  pulumi.Output<QuickBooksLinkedServiceRefreshTokenUnion?>?
  get refreshTokenValue => switch (refreshToken) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<QuickBooksLinkedServiceRefreshTokenUnion?>(
        input,
        (value) => value == null
            ? null
            : QuickBooksLinkedServiceRefreshTokenUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'accessTokenSecret': ?accessTokenSecret,
      'annotations': ?annotations,
      'companyId': ?companyId,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'connectionProperties': ?connectionProperties,
      'consumerKey': ?consumerKey,
      'consumerSecret': ?consumerSecret,
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'endpoint': ?endpoint,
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
      'refreshToken': ?refreshToken,
      'type': type,
      'useEncryptedEndpoints': ?useEncryptedEndpoints,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptionalInput(
        map['accessToken'],
        (value) => value,
      ),
      accessTokenSecret: pulumi.decodeOptionalInput(
        map['accessTokenSecret'],
        (value) => value,
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      companyId: pulumi.decodeOptionalInput(map['companyId'], (value) => value),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReference.fromMap,
      ),
      connectionProperties: pulumi.decodeOptionalInput(
        map['connectionProperties'],
        (value) => value,
      ),
      consumerKey: pulumi.decodeOptionalInput(
        map['consumerKey'],
        (value) => value,
      ),
      consumerSecret: pulumi.decodeOptionalInput(
        map['consumerSecret'],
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
      endpoint: pulumi.decodeOptionalInput(map['endpoint'], (value) => value),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      refreshToken: pulumi.decodeOptionalInput(
        map['refreshToken'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      useEncryptedEndpoints: pulumi.decodeOptionalInput(
        map['useEncryptedEndpoints'],
        (value) => value,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class QuickBooksLinkedServiceAccessTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    QuickBooksLinkedServiceAccessTokenUnion item => item,
    AzureKeyVaultSecretReference item =>
      QuickBooksLinkedServiceAccessTokenUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item => QuickBooksLinkedServiceAccessTokenUnionAsSecureString(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      QuickBooksLinkedServiceAccessTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid QuickBooksLinkedServiceAccessTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      QuickBooksLinkedServiceAccessTokenUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => QuickBooksLinkedServiceAccessTokenUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown QuickBooksLinkedServiceAccessTokenUnion discriminator',
    ),
  };
}

final class const QuickBooksLinkedServiceAccessTokenUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends QuickBooksLinkedServiceAccessTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const QuickBooksLinkedServiceAccessTokenUnionAsSecureString(
  final SecureString value,
) extends QuickBooksLinkedServiceAccessTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class QuickBooksLinkedServiceAccessTokenSecretUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    QuickBooksLinkedServiceAccessTokenSecretUnion item => item,
    AzureKeyVaultSecretReference item =>
      QuickBooksLinkedServiceAccessTokenSecretUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      QuickBooksLinkedServiceAccessTokenSecretUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      QuickBooksLinkedServiceAccessTokenSecretUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid QuickBooksLinkedServiceAccessTokenSecretUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      QuickBooksLinkedServiceAccessTokenSecretUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      QuickBooksLinkedServiceAccessTokenSecretUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown QuickBooksLinkedServiceAccessTokenSecretUnion discriminator',
    ),
  };
}

final class const QuickBooksLinkedServiceAccessTokenSecretUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends QuickBooksLinkedServiceAccessTokenSecretUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const QuickBooksLinkedServiceAccessTokenSecretUnionAsSecureString(
  final SecureString value,
) extends QuickBooksLinkedServiceAccessTokenSecretUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class QuickBooksLinkedServiceConsumerSecretUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    QuickBooksLinkedServiceConsumerSecretUnion item => item,
    AzureKeyVaultSecretReference item =>
      QuickBooksLinkedServiceConsumerSecretUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      QuickBooksLinkedServiceConsumerSecretUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      QuickBooksLinkedServiceConsumerSecretUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid QuickBooksLinkedServiceConsumerSecretUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      QuickBooksLinkedServiceConsumerSecretUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => QuickBooksLinkedServiceConsumerSecretUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown QuickBooksLinkedServiceConsumerSecretUnion discriminator',
    ),
  };
}

final class const QuickBooksLinkedServiceConsumerSecretUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends QuickBooksLinkedServiceConsumerSecretUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const QuickBooksLinkedServiceConsumerSecretUnionAsSecureString(
  final SecureString value,
) extends QuickBooksLinkedServiceConsumerSecretUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class QuickBooksLinkedServiceRefreshTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    QuickBooksLinkedServiceRefreshTokenUnion item => item,
    AzureKeyVaultSecretReference item =>
      QuickBooksLinkedServiceRefreshTokenUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item => QuickBooksLinkedServiceRefreshTokenUnionAsSecureString(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      QuickBooksLinkedServiceRefreshTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid QuickBooksLinkedServiceRefreshTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      QuickBooksLinkedServiceRefreshTokenUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => QuickBooksLinkedServiceRefreshTokenUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown QuickBooksLinkedServiceRefreshTokenUnion discriminator',
    ),
  };
}

final class const QuickBooksLinkedServiceRefreshTokenUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends QuickBooksLinkedServiceRefreshTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const QuickBooksLinkedServiceRefreshTokenUnionAsSecureString(
  final SecureString value,
) extends QuickBooksLinkedServiceRefreshTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
