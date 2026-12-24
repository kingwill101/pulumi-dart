import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Linked service for Salesforce Service Cloud.
class const SalesforceServiceCloudLinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The Salesforce API version used in ADF. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? apiVersion,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// The URL of Salesforce Service Cloud instance. Default is 'https://login.salesforce.com'. To copy data from sandbox, specify 'https://test.salesforce.com'. To copy data from custom domain, specify, for example, 'https://[domain].my.salesforce.com'. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? environmentUrl,

  /// Extended properties appended to the connection string. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? extendedProperties,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// The password for Basic authentication of the Salesforce instance.
  final pulumi.Input<dynamic>? password,

  /// The security token is optional to remotely access Salesforce instance.
  final pulumi.Input<dynamic>? securityToken,

  /// Type of linked service.
  /// Expected value is 'SalesforceServiceCloud'.
  required final pulumi.Input<String> type,

  /// The username for Basic authentication of the Salesforce instance. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? username,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [password].
  pulumi.Output<SalesforceServiceCloudLinkedServicePasswordUnion?>?
  get passwordValue => switch (password) {
    null => null,
    final input =>
      pulumi
          .decodeUnionInput<SalesforceServiceCloudLinkedServicePasswordUnion?>(
            input,
            (value) => value == null
                ? null
                : SalesforceServiceCloudLinkedServicePasswordUnion.fromValue(
                    value,
                  ),
          ),
  };

  /// Typed view of [securityToken].
  pulumi.Output<SalesforceServiceCloudLinkedServiceSecurityTokenUnion?>?
  get securityTokenValue => switch (securityToken) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        SalesforceServiceCloudLinkedServiceSecurityTokenUnion?
      >(
        input,
        (value) => value == null
            ? null
            : SalesforceServiceCloudLinkedServiceSecurityTokenUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'apiVersion': ?apiVersion,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'environmentUrl': ?environmentUrl,
      'extendedProperties': ?extendedProperties,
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
      'securityToken': ?securityToken,
      'type': type,
      'username': ?username,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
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
      environmentUrl: pulumi.decodeOptionalInput(
        map['environmentUrl'],
        (value) => value,
      ),
      extendedProperties: pulumi.decodeOptionalInput(
        map['extendedProperties'],
        (value) => value,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      password: pulumi.decodeOptionalInput(map['password'], (value) => value),
      securityToken: pulumi.decodeOptionalInput(
        map['securityToken'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(map['username'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class SalesforceServiceCloudLinkedServicePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SalesforceServiceCloudLinkedServicePasswordUnion item => item,
    AzureKeyVaultSecretReference item =>
      SalesforceServiceCloudLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      SalesforceServiceCloudLinkedServicePasswordUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      SalesforceServiceCloudLinkedServicePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SalesforceServiceCloudLinkedServicePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SalesforceServiceCloudLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      SalesforceServiceCloudLinkedServicePasswordUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SalesforceServiceCloudLinkedServicePasswordUnion discriminator',
    ),
  };
}

final class const SalesforceServiceCloudLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends SalesforceServiceCloudLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SalesforceServiceCloudLinkedServicePasswordUnionAsSecureString(
  final SecureString value,
) extends SalesforceServiceCloudLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class SalesforceServiceCloudLinkedServiceSecurityTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SalesforceServiceCloudLinkedServiceSecurityTokenUnion item => item,
    AzureKeyVaultSecretReference item =>
      SalesforceServiceCloudLinkedServiceSecurityTokenUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      SalesforceServiceCloudLinkedServiceSecurityTokenUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      SalesforceServiceCloudLinkedServiceSecurityTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SalesforceServiceCloudLinkedServiceSecurityTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SalesforceServiceCloudLinkedServiceSecurityTokenUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      SalesforceServiceCloudLinkedServiceSecurityTokenUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SalesforceServiceCloudLinkedServiceSecurityTokenUnion discriminator',
    ),
  };
}

final class const SalesforceServiceCloudLinkedServiceSecurityTokenUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends SalesforceServiceCloudLinkedServiceSecurityTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SalesforceServiceCloudLinkedServiceSecurityTokenUnionAsSecureString(
  final SecureString value,
) extends SalesforceServiceCloudLinkedServiceSecurityTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
