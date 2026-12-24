import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';
import 'secure_string_response.dart';

/// Linked service for DB2 data source.
class const Db2LinkedServiceResponse({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// AuthenticationType to be used for connection. It is mutually exclusive with connectionString property.
  final pulumi.Input<String?>? authenticationType,

  /// Certificate Common Name when TLS is enabled. It is mutually exclusive with connectionString property. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? certificateCommonName,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// The connection string. It is mutually exclusive with server, database, authenticationType, userName, packageCollection and certificateCommonName property. Type: string, SecureString or AzureKeyVaultSecretReference.
  final pulumi.Input<dynamic>? connectionString,

  /// Database name for connection. It is mutually exclusive with connectionString property. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? database,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. It is mutually exclusive with connectionString property. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Under where packages are created when querying database. It is mutually exclusive with connectionString property. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? packageCollection,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// Password for authentication.
  final pulumi.Input<dynamic>? password,

  /// Server name for connection. It is mutually exclusive with connectionString property. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? server,

  /// Type of linked service.
  /// Expected value is 'Db2'.
  required final pulumi.Input<String> type,

  /// Username for authentication. It is mutually exclusive with connectionString property. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? username,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [password].
  pulumi.Output<Db2LinkedServiceResponsePasswordUnion?>? get passwordValue =>
      switch (password) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<Db2LinkedServiceResponsePasswordUnion?>(
            input,
            (value) => value == null
                ? null
                : Db2LinkedServiceResponsePasswordUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'authenticationType': ?authenticationType,
      'certificateCommonName': ?certificateCommonName,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'connectionString': ?connectionString,
      'database': ?database,
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'packageCollection': ?packageCollection,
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
      'password': ?password,
      'server': ?server,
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
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      certificateCommonName: pulumi.decodeOptionalInput(
        map['certificateCommonName'],
        (value) => value,
      ),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReferenceResponse.fromMap,
      ),
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        (value) => value,
      ),
      database: pulumi.decodeOptionalInput(map['database'], (value) => value),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      packageCollection: pulumi.decodeOptionalInput(
        map['packageCollection'],
        (value) => value,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
      ),
      password: pulumi.decodeOptionalInput(map['password'], (value) => value),
      server: pulumi.decodeOptionalInput(map['server'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(map['username'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class Db2LinkedServiceResponsePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    Db2LinkedServiceResponsePasswordUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      Db2LinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      Db2LinkedServiceResponsePasswordUnionAsSecureStringResponse(item),
    Map map => pulumi.decodeObject(
      map,
      Db2LinkedServiceResponsePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid Db2LinkedServiceResponsePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      Db2LinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      Db2LinkedServiceResponsePasswordUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown Db2LinkedServiceResponsePasswordUnion discriminator',
    ),
  };
}

final class const Db2LinkedServiceResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends Db2LinkedServiceResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const Db2LinkedServiceResponsePasswordUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends Db2LinkedServiceResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
