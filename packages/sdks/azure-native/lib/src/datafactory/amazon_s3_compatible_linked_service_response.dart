import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';
import 'secure_string_response.dart';

/// Linked service for Amazon S3 Compatible.
class const AmazonS3CompatibleLinkedServiceResponse({
  /// The access key identifier of the Amazon S3 Compatible Identity and Access Management (IAM) user. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? accessKeyId,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// If true, use S3 path-style access instead of virtual hosted-style access. Default value is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? forcePathStyle,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// The secret access key of the Amazon S3 Compatible Identity and Access Management (IAM) user.
  final pulumi.Input<dynamic>? secretAccessKey,

  /// This value specifies the endpoint to access with the Amazon S3 Compatible Connector. This is an optional property; change it only if you want to try a different service endpoint or want to switch between https and http. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? serviceUrl,

  /// Type of linked service.
  /// Expected value is 'AmazonS3Compatible'.
  required final pulumi.Input<String> type,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [secretAccessKey].
  pulumi.Output<AmazonS3CompatibleLinkedServiceResponseSecretAccessKeyUnion?>?
  get secretAccessKeyValue => switch (secretAccessKey) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        AmazonS3CompatibleLinkedServiceResponseSecretAccessKeyUnion?
      >(
        input,
        (value) => value == null
            ? null
            : AmazonS3CompatibleLinkedServiceResponseSecretAccessKeyUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyId': ?accessKeyId,
      'annotations': ?annotations,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'forcePathStyle': ?forcePathStyle,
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
      forcePathStyle: pulumi.decodeOptionalInput(
        map['forcePathStyle'],
        (value) => value,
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
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class AmazonS3CompatibleLinkedServiceResponseSecretAccessKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AmazonS3CompatibleLinkedServiceResponseSecretAccessKeyUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      AmazonS3CompatibleLinkedServiceResponseSecretAccessKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      AmazonS3CompatibleLinkedServiceResponseSecretAccessKeyUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AmazonS3CompatibleLinkedServiceResponseSecretAccessKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AmazonS3CompatibleLinkedServiceResponseSecretAccessKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AmazonS3CompatibleLinkedServiceResponseSecretAccessKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      AmazonS3CompatibleLinkedServiceResponseSecretAccessKeyUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AmazonS3CompatibleLinkedServiceResponseSecretAccessKeyUnion discriminator',
    ),
  };
}

final class const AmazonS3CompatibleLinkedServiceResponseSecretAccessKeyUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends AmazonS3CompatibleLinkedServiceResponseSecretAccessKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AmazonS3CompatibleLinkedServiceResponseSecretAccessKeyUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends AmazonS3CompatibleLinkedServiceResponseSecretAccessKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
