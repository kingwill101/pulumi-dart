import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Google BigQuery service linked service.
class const GoogleBigQueryV2LinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The OAuth 2.0 authentication mechanism used for authentication.
  required final pulumi.Input<dynamic> authenticationType,

  /// The client id of the google application used to acquire the refresh token. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? clientId,

  /// The client secret of the google application used to acquire the refresh token.
  final pulumi.Input<dynamic>? clientSecret,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// The content of the .json key file that is used to authenticate the service account. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? keyFileContent,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// The default BigQuery project id to query against. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> projectId,

  /// The refresh token obtained from Google for authorizing access to BigQuery for UserAuthentication.
  final pulumi.Input<dynamic>? refreshToken,

  /// Type of linked service.
  /// Expected value is 'GoogleBigQueryV2'.
  required final pulumi.Input<String> type,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [clientSecret].
  pulumi.Output<GoogleBigQueryV2LinkedServiceClientSecretUnion?>?
  get clientSecretValue => switch (clientSecret) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<GoogleBigQueryV2LinkedServiceClientSecretUnion?>(
        input,
        (value) => value == null
            ? null
            : GoogleBigQueryV2LinkedServiceClientSecretUnion.fromValue(value),
      ),
  };

  /// Typed view of [keyFileContent].
  pulumi.Output<GoogleBigQueryV2LinkedServiceKeyFileContentUnion?>?
  get keyFileContentValue => switch (keyFileContent) {
    null => null,
    final input =>
      pulumi
          .decodeUnionInput<GoogleBigQueryV2LinkedServiceKeyFileContentUnion?>(
            input,
            (value) => value == null
                ? null
                : GoogleBigQueryV2LinkedServiceKeyFileContentUnion.fromValue(
                    value,
                  ),
          ),
  };

  /// Typed view of [refreshToken].
  pulumi.Output<GoogleBigQueryV2LinkedServiceRefreshTokenUnion?>?
  get refreshTokenValue => switch (refreshToken) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<GoogleBigQueryV2LinkedServiceRefreshTokenUnion?>(
        input,
        (value) => value == null
            ? null
            : GoogleBigQueryV2LinkedServiceRefreshTokenUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'authenticationType': authenticationType,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'keyFileContent': ?keyFileContent,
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
      'projectId': projectId,
      'refreshToken': ?refreshToken,
      'type': type,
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
      clientId: pulumi.decodeOptionalInput(map['clientId'], (value) => value),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        (value) => value,
      ),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReference.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      keyFileContent: pulumi.decodeOptionalInput(
        map['keyFileContent'],
        (value) => value,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      projectId: pulumi.decodeInput(map['projectId'], (value) => value),
      refreshToken: pulumi.decodeOptionalInput(
        map['refreshToken'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GoogleBigQueryV2LinkedServiceClientSecretUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GoogleBigQueryV2LinkedServiceClientSecretUnion item => item,
    AzureKeyVaultSecretReference item =>
      GoogleBigQueryV2LinkedServiceClientSecretUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      GoogleBigQueryV2LinkedServiceClientSecretUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      GoogleBigQueryV2LinkedServiceClientSecretUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GoogleBigQueryV2LinkedServiceClientSecretUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      GoogleBigQueryV2LinkedServiceClientSecretUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      GoogleBigQueryV2LinkedServiceClientSecretUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GoogleBigQueryV2LinkedServiceClientSecretUnion discriminator',
    ),
  };
}

final class const GoogleBigQueryV2LinkedServiceClientSecretUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends GoogleBigQueryV2LinkedServiceClientSecretUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const GoogleBigQueryV2LinkedServiceClientSecretUnionAsSecureString(
  final SecureString value,
) extends GoogleBigQueryV2LinkedServiceClientSecretUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class GoogleBigQueryV2LinkedServiceKeyFileContentUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GoogleBigQueryV2LinkedServiceKeyFileContentUnion item => item,
    AzureKeyVaultSecretReference item =>
      GoogleBigQueryV2LinkedServiceKeyFileContentUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      GoogleBigQueryV2LinkedServiceKeyFileContentUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      GoogleBigQueryV2LinkedServiceKeyFileContentUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GoogleBigQueryV2LinkedServiceKeyFileContentUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      GoogleBigQueryV2LinkedServiceKeyFileContentUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      GoogleBigQueryV2LinkedServiceKeyFileContentUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GoogleBigQueryV2LinkedServiceKeyFileContentUnion discriminator',
    ),
  };
}

final class const GoogleBigQueryV2LinkedServiceKeyFileContentUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends GoogleBigQueryV2LinkedServiceKeyFileContentUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const GoogleBigQueryV2LinkedServiceKeyFileContentUnionAsSecureString(
  final SecureString value,
) extends GoogleBigQueryV2LinkedServiceKeyFileContentUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class GoogleBigQueryV2LinkedServiceRefreshTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GoogleBigQueryV2LinkedServiceRefreshTokenUnion item => item,
    AzureKeyVaultSecretReference item =>
      GoogleBigQueryV2LinkedServiceRefreshTokenUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      GoogleBigQueryV2LinkedServiceRefreshTokenUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      GoogleBigQueryV2LinkedServiceRefreshTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GoogleBigQueryV2LinkedServiceRefreshTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      GoogleBigQueryV2LinkedServiceRefreshTokenUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      GoogleBigQueryV2LinkedServiceRefreshTokenUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GoogleBigQueryV2LinkedServiceRefreshTokenUnion discriminator',
    ),
  };
}

final class const GoogleBigQueryV2LinkedServiceRefreshTokenUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends GoogleBigQueryV2LinkedServiceRefreshTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const GoogleBigQueryV2LinkedServiceRefreshTokenUnionAsSecureString(
  final SecureString value,
) extends GoogleBigQueryV2LinkedServiceRefreshTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
