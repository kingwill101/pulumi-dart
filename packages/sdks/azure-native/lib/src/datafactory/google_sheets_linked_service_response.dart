import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';
import 'secure_string_response.dart';

/// Linked service for GoogleSheets.
class const GoogleSheetsLinkedServiceResponse({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The api token for the GoogleSheets source.
  required final pulumi.Input<dynamic> apiToken,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// Type of linked service.
  /// Expected value is 'GoogleSheets'.
  required final pulumi.Input<String> type,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [apiToken].
  pulumi.Output<GoogleSheetsLinkedServiceResponseApiTokenUnion>
  get apiTokenValue =>
      pulumi.decodeUnionInput<GoogleSheetsLinkedServiceResponseApiTokenUnion>(
        apiToken,
        GoogleSheetsLinkedServiceResponseApiTokenUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'apiToken': apiToken,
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
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GoogleSheetsLinkedServiceResponseApiTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GoogleSheetsLinkedServiceResponseApiTokenUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      GoogleSheetsLinkedServiceResponseApiTokenUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      GoogleSheetsLinkedServiceResponseApiTokenUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GoogleSheetsLinkedServiceResponseApiTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GoogleSheetsLinkedServiceResponseApiTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      GoogleSheetsLinkedServiceResponseApiTokenUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      GoogleSheetsLinkedServiceResponseApiTokenUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GoogleSheetsLinkedServiceResponseApiTokenUnion discriminator',
    ),
  };
}

final class const GoogleSheetsLinkedServiceResponseApiTokenUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends GoogleSheetsLinkedServiceResponseApiTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const GoogleSheetsLinkedServiceResponseApiTokenUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends GoogleSheetsLinkedServiceResponseApiTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
