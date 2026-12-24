import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'credential_reference.dart';
import 'integration_runtime_reference.dart';
import 'linked_service_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// HDInsight linked service.
class const HDInsightLinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// HDInsight cluster authentication type.
  final pulumi.Input<dynamic>? clusterAuthType,

  /// HDInsight cluster URI. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> clusterUri,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// The credential reference containing MI authentication information for the HDInsight cluster.
  final pulumi.Input<CredentialReference?>? credential,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Specify the FileSystem if the main storage for the HDInsight is ADLS Gen2. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? fileSystem,

  /// A reference to the Azure SQL linked service that points to the HCatalog database.
  final pulumi.Input<LinkedServiceReference?>? hcatalogLinkedServiceName,

  /// Specify if the HDInsight is created with ESP (Enterprise Security Package). Type: Boolean.
  final pulumi.Input<dynamic>? isEspEnabled,

  /// The Azure Storage linked service reference.
  final pulumi.Input<LinkedServiceReference?>? linkedServiceName,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// HDInsight cluster password.
  final pulumi.Input<dynamic>? password,

  /// Type of linked service.
  /// Expected value is 'HDInsight'.
  required final pulumi.Input<String> type,

  /// HDInsight cluster user name. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? userName,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [password].
  pulumi.Output<HDInsightLinkedServicePasswordUnion?>? get passwordValue =>
      switch (password) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<HDInsightLinkedServicePasswordUnion?>(
            input,
            (value) => value == null
                ? null
                : HDInsightLinkedServicePasswordUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'clusterAuthType': ?clusterAuthType,
      'clusterUri': clusterUri,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialReference,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'fileSystem': ?fileSystem,
      'hcatalogLinkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReference,
            Map<String, dynamic>
          >(hcatalogLinkedServiceName, (value) => value.toMap()),
      'isEspEnabled': ?isEspEnabled,
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReference,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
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
      clusterAuthType: pulumi.decodeOptionalInput(
        map['clusterAuthType'],
        (value) => value,
      ),
      clusterUri: pulumi.decodeInput(map['clusterUri'], (value) => value),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReference.fromMap,
      ),
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        CredentialReference.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      fileSystem: pulumi.decodeOptionalInput(
        map['fileSystem'],
        (value) => value,
      ),
      hcatalogLinkedServiceName: pulumi.decodeOptionalObjectInput(
        map['hcatalogLinkedServiceName'],
        LinkedServiceReference.fromMap,
      ),
      isEspEnabled: pulumi.decodeOptionalInput(
        map['isEspEnabled'],
        (value) => value,
      ),
      linkedServiceName: pulumi.decodeOptionalObjectInput(
        map['linkedServiceName'],
        LinkedServiceReference.fromMap,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      password: pulumi.decodeOptionalInput(map['password'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userName: pulumi.decodeOptionalInput(map['userName'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class HDInsightLinkedServicePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    HDInsightLinkedServicePasswordUnion item => item,
    AzureKeyVaultSecretReference item =>
      HDInsightLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => HDInsightLinkedServicePasswordUnionAsSecureString(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      HDInsightLinkedServicePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid HDInsightLinkedServicePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      HDInsightLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => HDInsightLinkedServicePasswordUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown HDInsightLinkedServicePasswordUnion discriminator',
    ),
  };
}

final class const HDInsightLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends HDInsightLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const HDInsightLinkedServicePasswordUnionAsSecureString(
  final SecureString value,
) extends HDInsightLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
