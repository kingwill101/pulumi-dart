import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Linked service for Quickbase.
class const QuickbaseLinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// Type of linked service.
  /// Expected value is 'Quickbase'.
  required final pulumi.Input<String> type,

  /// The url to connect Quickbase source. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> url,

  /// The user token for the Quickbase source.
  required final pulumi.Input<dynamic> userToken,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [userToken].
  pulumi.Output<QuickbaseLinkedServiceUserTokenUnion> get userTokenValue =>
      pulumi.decodeUnionInput<QuickbaseLinkedServiceUserTokenUnion>(
        userToken,
        QuickbaseLinkedServiceUserTokenUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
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
      'url': url,
      'userToken': userToken,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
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
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], (value) => value),
      userToken: pulumi.decodeInput(map['userToken'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class QuickbaseLinkedServiceUserTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    QuickbaseLinkedServiceUserTokenUnion item => item,
    AzureKeyVaultSecretReference item =>
      QuickbaseLinkedServiceUserTokenUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => QuickbaseLinkedServiceUserTokenUnionAsSecureString(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      QuickbaseLinkedServiceUserTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid QuickbaseLinkedServiceUserTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      QuickbaseLinkedServiceUserTokenUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => QuickbaseLinkedServiceUserTokenUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown QuickbaseLinkedServiceUserTokenUnion discriminator',
    ),
  };
}

final class const QuickbaseLinkedServiceUserTokenUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends QuickbaseLinkedServiceUserTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const QuickbaseLinkedServiceUserTokenUnionAsSecureString(
  final SecureString value,
) extends QuickbaseLinkedServiceUserTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
