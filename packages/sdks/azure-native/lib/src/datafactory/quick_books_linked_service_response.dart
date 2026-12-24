import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';
import 'secure_string_response.dart';

/// QuickBooks server linked service. This linked service has supported version property. The Version 1.0 is scheduled for deprecation while your pipeline will continue to run after EOL but without any bug fix or new features.
class const QuickBooksLinkedServiceResponse({
  /// The access token for OAuth 2.0 authentication.
  final pulumi.Input<dynamic>? accessToken,

  /// The access token secret is deprecated for OAuth 1.0 authentication. Only used for version 1.0.
  final pulumi.Input<dynamic>? accessTokenSecret,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The company ID of the QuickBooks company to authorize.
  final pulumi.Input<dynamic>? companyId,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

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
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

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
  pulumi.Output<QuickBooksLinkedServiceResponseAccessTokenUnion?>?
  get accessTokenValue => switch (accessToken) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<QuickBooksLinkedServiceResponseAccessTokenUnion?>(
        input,
        (value) => value == null
            ? null
            : QuickBooksLinkedServiceResponseAccessTokenUnion.fromValue(value),
      ),
  };

  /// Typed view of [accessTokenSecret].
  pulumi.Output<QuickBooksLinkedServiceResponseAccessTokenSecretUnion?>?
  get accessTokenSecretValue => switch (accessTokenSecret) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        QuickBooksLinkedServiceResponseAccessTokenSecretUnion?
      >(
        input,
        (value) => value == null
            ? null
            : QuickBooksLinkedServiceResponseAccessTokenSecretUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [consumerSecret].
  pulumi.Output<QuickBooksLinkedServiceResponseConsumerSecretUnion?>?
  get consumerSecretValue => switch (consumerSecret) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        QuickBooksLinkedServiceResponseConsumerSecretUnion?
      >(
        input,
        (value) => value == null
            ? null
            : QuickBooksLinkedServiceResponseConsumerSecretUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [refreshToken].
  pulumi.Output<QuickBooksLinkedServiceResponseRefreshTokenUnion?>?
  get refreshTokenValue => switch (refreshToken) {
    null => null,
    final input =>
      pulumi
          .decodeUnionInput<QuickBooksLinkedServiceResponseRefreshTokenUnion?>(
            input,
            (value) => value == null
                ? null
                : QuickBooksLinkedServiceResponseRefreshTokenUnion.fromValue(
                    value,
                  ),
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
            IntegrationRuntimeReferenceResponse,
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
        IntegrationRuntimeReferenceResponse.fromMap,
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
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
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
sealed class QuickBooksLinkedServiceResponseAccessTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    QuickBooksLinkedServiceResponseAccessTokenUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      QuickBooksLinkedServiceResponseAccessTokenUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      QuickBooksLinkedServiceResponseAccessTokenUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      QuickBooksLinkedServiceResponseAccessTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid QuickBooksLinkedServiceResponseAccessTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      QuickBooksLinkedServiceResponseAccessTokenUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      QuickBooksLinkedServiceResponseAccessTokenUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown QuickBooksLinkedServiceResponseAccessTokenUnion discriminator',
    ),
  };
}

final class const QuickBooksLinkedServiceResponseAccessTokenUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends QuickBooksLinkedServiceResponseAccessTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const QuickBooksLinkedServiceResponseAccessTokenUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends QuickBooksLinkedServiceResponseAccessTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class QuickBooksLinkedServiceResponseAccessTokenSecretUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    QuickBooksLinkedServiceResponseAccessTokenSecretUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      QuickBooksLinkedServiceResponseAccessTokenSecretUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      QuickBooksLinkedServiceResponseAccessTokenSecretUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      QuickBooksLinkedServiceResponseAccessTokenSecretUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid QuickBooksLinkedServiceResponseAccessTokenSecretUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      QuickBooksLinkedServiceResponseAccessTokenSecretUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      QuickBooksLinkedServiceResponseAccessTokenSecretUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown QuickBooksLinkedServiceResponseAccessTokenSecretUnion discriminator',
    ),
  };
}

final class const QuickBooksLinkedServiceResponseAccessTokenSecretUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends QuickBooksLinkedServiceResponseAccessTokenSecretUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const QuickBooksLinkedServiceResponseAccessTokenSecretUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends QuickBooksLinkedServiceResponseAccessTokenSecretUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class QuickBooksLinkedServiceResponseConsumerSecretUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    QuickBooksLinkedServiceResponseConsumerSecretUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      QuickBooksLinkedServiceResponseConsumerSecretUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      QuickBooksLinkedServiceResponseConsumerSecretUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      QuickBooksLinkedServiceResponseConsumerSecretUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid QuickBooksLinkedServiceResponseConsumerSecretUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      QuickBooksLinkedServiceResponseConsumerSecretUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      QuickBooksLinkedServiceResponseConsumerSecretUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown QuickBooksLinkedServiceResponseConsumerSecretUnion discriminator',
    ),
  };
}

final class const QuickBooksLinkedServiceResponseConsumerSecretUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends QuickBooksLinkedServiceResponseConsumerSecretUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const QuickBooksLinkedServiceResponseConsumerSecretUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends QuickBooksLinkedServiceResponseConsumerSecretUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class QuickBooksLinkedServiceResponseRefreshTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    QuickBooksLinkedServiceResponseRefreshTokenUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      QuickBooksLinkedServiceResponseRefreshTokenUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      QuickBooksLinkedServiceResponseRefreshTokenUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      QuickBooksLinkedServiceResponseRefreshTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid QuickBooksLinkedServiceResponseRefreshTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      QuickBooksLinkedServiceResponseRefreshTokenUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      QuickBooksLinkedServiceResponseRefreshTokenUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown QuickBooksLinkedServiceResponseRefreshTokenUnion discriminator',
    ),
  };
}

final class const QuickBooksLinkedServiceResponseRefreshTokenUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends QuickBooksLinkedServiceResponseRefreshTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const QuickBooksLinkedServiceResponseRefreshTokenUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends QuickBooksLinkedServiceResponseRefreshTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
