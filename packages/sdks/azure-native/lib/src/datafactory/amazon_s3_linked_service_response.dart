import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';
import 'secure_string_response.dart';

/// Linked service for Amazon S3.
class const AmazonS3LinkedServiceResponse({
  /// The access key identifier of the Amazon S3 Identity and Access Management (IAM) user. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? accessKeyId,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The authentication type of S3. Allowed value: AccessKey (default) or TemporarySecurityCredentials. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? authenticationType,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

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
  pulumi.Output<AmazonS3LinkedServiceResponseSecretAccessKeyUnion?>?
  get secretAccessKeyValue => switch (secretAccessKey) {
    null => null,
    final input =>
      pulumi
          .decodeUnionInput<AmazonS3LinkedServiceResponseSecretAccessKeyUnion?>(
            input,
            (value) => value == null
                ? null
                : AmazonS3LinkedServiceResponseSecretAccessKeyUnion.fromValue(
                    value,
                  ),
          ),
  };

  /// Typed view of [sessionToken].
  pulumi.Output<AmazonS3LinkedServiceResponseSessionTokenUnion?>?
  get sessionTokenValue => switch (sessionToken) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<AmazonS3LinkedServiceResponseSessionTokenUnion?>(
        input,
        (value) => value == null
            ? null
            : AmazonS3LinkedServiceResponseSessionTokenUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyId': ?accessKeyId,
      'annotations': ?annotations,
      'authenticationType': ?authenticationType,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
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
        IntegrationRuntimeReferenceResponse.fromMap,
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
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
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
sealed class AmazonS3LinkedServiceResponseSecretAccessKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AmazonS3LinkedServiceResponseSecretAccessKeyUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      AmazonS3LinkedServiceResponseSecretAccessKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      AmazonS3LinkedServiceResponseSecretAccessKeyUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AmazonS3LinkedServiceResponseSecretAccessKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AmazonS3LinkedServiceResponseSecretAccessKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AmazonS3LinkedServiceResponseSecretAccessKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      AmazonS3LinkedServiceResponseSecretAccessKeyUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AmazonS3LinkedServiceResponseSecretAccessKeyUnion discriminator',
    ),
  };
}

final class const AmazonS3LinkedServiceResponseSecretAccessKeyUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends AmazonS3LinkedServiceResponseSecretAccessKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AmazonS3LinkedServiceResponseSecretAccessKeyUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends AmazonS3LinkedServiceResponseSecretAccessKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class AmazonS3LinkedServiceResponseSessionTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AmazonS3LinkedServiceResponseSessionTokenUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      AmazonS3LinkedServiceResponseSessionTokenUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      AmazonS3LinkedServiceResponseSessionTokenUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AmazonS3LinkedServiceResponseSessionTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AmazonS3LinkedServiceResponseSessionTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AmazonS3LinkedServiceResponseSessionTokenUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      AmazonS3LinkedServiceResponseSessionTokenUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AmazonS3LinkedServiceResponseSessionTokenUnion discriminator',
    ),
  };
}

final class const AmazonS3LinkedServiceResponseSessionTokenUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends AmazonS3LinkedServiceResponseSessionTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AmazonS3LinkedServiceResponseSessionTokenUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends AmazonS3LinkedServiceResponseSessionTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
