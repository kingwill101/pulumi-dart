import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Azure Data Lake Analytics linked service.
class const AzureDataLakeAnalyticsLinkedService({
  /// The Azure Data Lake Analytics account name. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> accountName,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Azure Data Lake Analytics URI Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? dataLakeAnalyticsUri,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// Data Lake Analytics account resource group name (if different from Data Factory account). Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? resourceGroupName,

  /// The ID of the application used to authenticate against the Azure Data Lake Analytics account. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalId,

  /// The Key of the application used to authenticate against the Azure Data Lake Analytics account.
  final pulumi.Input<dynamic>? servicePrincipalKey,

  /// Data Lake Analytics account subscription ID (if different from Data Factory account). Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? subscriptionId,

  /// The name or ID of the tenant to which the service principal belongs. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> tenant,

  /// Type of linked service.
  /// Expected value is 'AzureDataLakeAnalytics'.
  required final pulumi.Input<String> type,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [servicePrincipalKey].
  pulumi.Output<AzureDataLakeAnalyticsLinkedServiceServicePrincipalKeyUnion?>?
  get servicePrincipalKeyValue => switch (servicePrincipalKey) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        AzureDataLakeAnalyticsLinkedServiceServicePrincipalKeyUnion?
      >(
        input,
        (value) => value == null
            ? null
            : AzureDataLakeAnalyticsLinkedServiceServicePrincipalKeyUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'annotations': ?annotations,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'dataLakeAnalyticsUri': ?dataLakeAnalyticsUri,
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
      'resourceGroupName': ?resourceGroupName,
      'servicePrincipalId': ?servicePrincipalId,
      'servicePrincipalKey': ?servicePrincipalKey,
      'subscriptionId': ?subscriptionId,
      'tenant': tenant,
      'type': type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], (value) => value),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReference.fromMap,
      ),
      dataLakeAnalyticsUri: pulumi.decodeOptionalInput(
        map['dataLakeAnalyticsUri'],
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
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        (value) => value,
      ),
      servicePrincipalId: pulumi.decodeOptionalInput(
        map['servicePrincipalId'],
        (value) => value,
      ),
      servicePrincipalKey: pulumi.decodeOptionalInput(
        map['servicePrincipalKey'],
        (value) => value,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        (value) => value,
      ),
      tenant: pulumi.decodeInput(map['tenant'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class AzureDataLakeAnalyticsLinkedServiceServicePrincipalKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureDataLakeAnalyticsLinkedServiceServicePrincipalKeyUnion item => item,
    AzureKeyVaultSecretReference item =>
      AzureDataLakeAnalyticsLinkedServiceServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      AzureDataLakeAnalyticsLinkedServiceServicePrincipalKeyUnionAsSecureString(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureDataLakeAnalyticsLinkedServiceServicePrincipalKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureDataLakeAnalyticsLinkedServiceServicePrincipalKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AzureDataLakeAnalyticsLinkedServiceServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      AzureDataLakeAnalyticsLinkedServiceServicePrincipalKeyUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureDataLakeAnalyticsLinkedServiceServicePrincipalKeyUnion discriminator',
    ),
  };
}

final class const AzureDataLakeAnalyticsLinkedServiceServicePrincipalKeyUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends AzureDataLakeAnalyticsLinkedServiceServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AzureDataLakeAnalyticsLinkedServiceServicePrincipalKeyUnionAsSecureString(
  final SecureString value,
) extends AzureDataLakeAnalyticsLinkedServiceServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
