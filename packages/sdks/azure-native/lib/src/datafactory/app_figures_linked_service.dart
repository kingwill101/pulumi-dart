import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'secure_string.dart';

/// Linked service for AppFigures.
class const AppFiguresLinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The client key for the AppFigures source.
  required final pulumi.Input<dynamic> clientKey,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// The password of the AppFigures source.
  required final pulumi.Input<dynamic> password,

  /// Type of linked service.
  /// Expected value is 'AppFigures'.
  required final pulumi.Input<String> type,

  /// The username of the Appfigures source. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> userName,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [clientKey].
  pulumi.Output<AppFiguresLinkedServiceClientKeyUnion> get clientKeyValue =>
      pulumi.decodeUnionInput<AppFiguresLinkedServiceClientKeyUnion>(
        clientKey,
        AppFiguresLinkedServiceClientKeyUnion.fromValue,
      );

  /// Typed view of [password].
  pulumi.Output<AppFiguresLinkedServicePasswordUnion> get passwordValue =>
      pulumi.decodeUnionInput<AppFiguresLinkedServicePasswordUnion>(
        password,
        AppFiguresLinkedServicePasswordUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'clientKey': clientKey,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'description': ?description,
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
      'password': password,
      'type': type,
      'userName': userName,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      clientKey: pulumi.decodeInput(map['clientKey'], (value) => value),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReference.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      password: pulumi.decodeInput(map['password'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userName: pulumi.decodeInput(map['userName'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class AppFiguresLinkedServiceClientKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AppFiguresLinkedServiceClientKeyUnion item => item,
    AzureKeyVaultSecretReference item =>
      AppFiguresLinkedServiceClientKeyUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => AppFiguresLinkedServiceClientKeyUnionAsSecureString(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      AppFiguresLinkedServiceClientKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AppFiguresLinkedServiceClientKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AppFiguresLinkedServiceClientKeyUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => AppFiguresLinkedServiceClientKeyUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AppFiguresLinkedServiceClientKeyUnion discriminator',
    ),
  };
}

final class const AppFiguresLinkedServiceClientKeyUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends AppFiguresLinkedServiceClientKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AppFiguresLinkedServiceClientKeyUnionAsSecureString(
  final SecureString value,
) extends AppFiguresLinkedServiceClientKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class AppFiguresLinkedServicePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AppFiguresLinkedServicePasswordUnion item => item,
    AzureKeyVaultSecretReference item =>
      AppFiguresLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => AppFiguresLinkedServicePasswordUnionAsSecureString(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      AppFiguresLinkedServicePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AppFiguresLinkedServicePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AppFiguresLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => AppFiguresLinkedServicePasswordUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AppFiguresLinkedServicePasswordUnion discriminator',
    ),
  };
}

final class const AppFiguresLinkedServicePasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends AppFiguresLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AppFiguresLinkedServicePasswordUnionAsSecureString(
  final SecureString value,
) extends AppFiguresLinkedServicePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
