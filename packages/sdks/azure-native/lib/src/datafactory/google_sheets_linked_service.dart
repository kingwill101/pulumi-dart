import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Linked service for GoogleSheets.
class const GoogleSheetsLinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The api token for the GoogleSheets source.
  required final pulumi.Input<dynamic> apiToken,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// Type of linked service.
  /// Expected value is 'GoogleSheets'.
  required final pulumi.Input<String> type,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [apiToken].
  pulumi.Output<GoogleSheetsLinkedServiceApiTokenUnion> get apiTokenValue =>
      pulumi.decodeUnionInput<GoogleSheetsLinkedServiceApiTokenUnion>(
        apiToken,
        GoogleSheetsLinkedServiceApiTokenUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'apiToken': apiToken,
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
      apiToken: pulumi.decodeInput(map['apiToken'], (value) => value),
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
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GoogleSheetsLinkedServiceApiTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GoogleSheetsLinkedServiceApiTokenUnion item => item,
    AzureKeyVaultSecretReference item =>
      GoogleSheetsLinkedServiceApiTokenUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item => GoogleSheetsLinkedServiceApiTokenUnionAsSecureString(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      GoogleSheetsLinkedServiceApiTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GoogleSheetsLinkedServiceApiTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      GoogleSheetsLinkedServiceApiTokenUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => GoogleSheetsLinkedServiceApiTokenUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown GoogleSheetsLinkedServiceApiTokenUnion discriminator',
    ),
  };
}

final class const GoogleSheetsLinkedServiceApiTokenUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends GoogleSheetsLinkedServiceApiTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const GoogleSheetsLinkedServiceApiTokenUnionAsSecureString(
  final SecureString value,
) extends GoogleSheetsLinkedServiceApiTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
