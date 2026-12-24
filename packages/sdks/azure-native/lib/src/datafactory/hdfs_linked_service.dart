import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Hadoop Distributed File System (HDFS) linked service.
class const HdfsLinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// Type of authentication used to connect to the HDFS. Possible values are: Anonymous and Windows. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? authenticationType,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// Password for Windows authentication.
  final pulumi.Input<dynamic>? password,

  /// Type of linked service.
  /// Expected value is 'Hdfs'.
  required final pulumi.Input<String> type,

  /// The URL of the HDFS service endpoint, e.g. http://myhostname:50070/webhdfs/v1 . Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> url,

  /// User name for Windows authentication. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? userName,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [password].
  pulumi.Output<HdfsLinkedServicePasswordUnion?>? get passwordValue =>
      switch (password) {
        null => null,
        final input => pulumi.decodeUnionInput<HdfsLinkedServicePasswordUnion?>(
          input,
          (value) => value == null
              ? null
              : HdfsLinkedServicePasswordUnion.fromValue(value),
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
      'password': ?password,
      'type': type,
      'url': url,
      'userName': ?userName,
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
      password: pulumi.decodeOptionalInput(map['password'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], (value) => value),
      userName: pulumi.decodeOptionalInput(map['userName'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class HdfsLinkedServicePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    HdfsLinkedServicePasswordUnion item => item,
    AzureKeyVaultSecretReference item =>
      HdfsLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => HdfsLinkedServicePasswordUnionAsSecureString(item),
    Map map => pulumi.decodeObject(map, HdfsLinkedServicePasswordUnion.fromMap),
    _ => throw FormatException('Invalid HdfsLinkedServicePasswordUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      HdfsLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => HdfsLinkedServicePasswordUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown HdfsLinkedServicePasswordUnion discriminator',
    ),
  };
}

final class const HdfsLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends HdfsLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const HdfsLinkedServicePasswordUnionAsSecureString(
  final SecureString value,
) extends HdfsLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
