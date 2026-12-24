import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Linked service for Amazon S3.
class const AmazonS3LinkedService({
  /// The access key identifier of the Amazon S3 Identity and Access Management (IAM) user. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? accessKeyId,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The authentication type of S3. Allowed value: AccessKey (default) or TemporarySecurityCredentials. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? authenticationType,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// The secret access key of the Amazon S3 Identity and Access Management (IAM) user.
  final pulumi.Input<dynamic>? secretAccessKey,

  /// This value specifies the endpoint to access with the S3 Connector. This is an optional property; change it only if you want to try a different service endpoint or want to switch between https and http. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? serviceUrl,

  /// The session token for the S3 temporary security credential.
  final pulumi.Input<dynamic>? sessionToken,

  /// Type of linked service.
  /// Expected value is 'AmazonS3'.
  required final pulumi.Input<String> type,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [secretAccessKey].
  pulumi.Output<AmazonS3LinkedServiceSecretAccessKeyUnion?>?
  get secretAccessKeyValue => switch (secretAccessKey) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<AmazonS3LinkedServiceSecretAccessKeyUnion?>(
        input,
        (value) => value == null
            ? null
            : AmazonS3LinkedServiceSecretAccessKeyUnion.fromValue(value),
      ),
  };

  /// Typed view of [sessionToken].
  pulumi.Output<AmazonS3LinkedServiceSessionTokenUnion?>?
  get sessionTokenValue => switch (sessionToken) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<AmazonS3LinkedServiceSessionTokenUnion?>(
        input,
        (value) => value == null
            ? null
            : AmazonS3LinkedServiceSessionTokenUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyId': ?accessKeyId,
      'annotations': ?annotations,
      'authenticationType': ?authenticationType,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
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
      'secretAccessKey': ?secretAccessKey,
      'serviceUrl': ?serviceUrl,
      'sessionToken': ?sessionToken,
      'type': type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyId: pulumi.decodeOptionalInput(
        map['accessKeyId'],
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
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      secretAccessKey: pulumi.decodeOptionalInput(
        map['secretAccessKey'],
        (value) => value,
      ),
      serviceUrl: pulumi.decodeOptionalInput(
        map['serviceUrl'],
        (value) => value,
      ),
      sessionToken: pulumi.decodeOptionalInput(
        map['sessionToken'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class AmazonS3LinkedServiceSecretAccessKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AmazonS3LinkedServiceSecretAccessKeyUnion item => item,
    AzureKeyVaultSecretReference item =>
      AmazonS3LinkedServiceSecretAccessKeyUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      AmazonS3LinkedServiceSecretAccessKeyUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      AmazonS3LinkedServiceSecretAccessKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AmazonS3LinkedServiceSecretAccessKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AmazonS3LinkedServiceSecretAccessKeyUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => AmazonS3LinkedServiceSecretAccessKeyUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AmazonS3LinkedServiceSecretAccessKeyUnion discriminator',
    ),
  };
}

final class const AmazonS3LinkedServiceSecretAccessKeyUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends AmazonS3LinkedServiceSecretAccessKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AmazonS3LinkedServiceSecretAccessKeyUnionAsSecureString(
  final SecureString value,
) extends AmazonS3LinkedServiceSecretAccessKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class AmazonS3LinkedServiceSessionTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AmazonS3LinkedServiceSessionTokenUnion item => item,
    AzureKeyVaultSecretReference item =>
      AmazonS3LinkedServiceSessionTokenUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item => AmazonS3LinkedServiceSessionTokenUnionAsSecureString(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      AmazonS3LinkedServiceSessionTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AmazonS3LinkedServiceSessionTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AmazonS3LinkedServiceSessionTokenUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => AmazonS3LinkedServiceSessionTokenUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AmazonS3LinkedServiceSessionTokenUnion discriminator',
    ),
  };
}

final class const AmazonS3LinkedServiceSessionTokenUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends AmazonS3LinkedServiceSessionTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AmazonS3LinkedServiceSessionTokenUnionAsSecureString(
  final SecureString value,
) extends AmazonS3LinkedServiceSessionTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
