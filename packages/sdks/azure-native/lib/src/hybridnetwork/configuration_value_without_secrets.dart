import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_deployment_resource_reference.dart';
import 'secret_deployment_resource_reference.dart';

/// The ConfigurationValue with no secrets.
class const ConfigurationValueWithoutSecrets({
  /// The configuration group schema resource reference.
  final pulumi.Input<dynamic>? configurationGroupSchemaResourceReference,

  /// The secret type which indicates if secret or not.
  /// Expected value is 'Open'.
  required final pulumi.Input<String> configurationType,

  /// Name and value pairs that define the configuration value. It can be a well formed escaped JSON string.
  final pulumi.Input<String?>? configurationValue,
}) {
  /// Typed view of [configurationGroupSchemaResourceReference].
  pulumi.Output<
    ConfigurationValueWithoutSecretsConfigurationGroupSchemaResourceReferenceUnion?
  >?
  get configurationGroupSchemaResourceReferenceValue =>
      switch (configurationGroupSchemaResourceReference) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<
            ConfigurationValueWithoutSecretsConfigurationGroupSchemaResourceReferenceUnion?
          >(
            input,
            (value) => value == null
                ? null
                : ConfigurationValueWithoutSecretsConfigurationGroupSchemaResourceReferenceUnion.fromValue(
                    value,
                  ),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationGroupSchemaResourceReference':
          ?configurationGroupSchemaResourceReference,
      'configurationType': configurationType,
      'configurationValue': ?configurationValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationGroupSchemaResourceReference: pulumi.decodeOptionalInput(
        map['configurationGroupSchemaResourceReference'],
        (value) => value,
      ),
      configurationType: pulumi.decodeInput(
        map['configurationType'],
        pulumi.decodeString,
      ),
      configurationValue: pulumi.decodeOptionalInput(
        map['configurationValue'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'idType' wire property.
sealed class ConfigurationValueWithoutSecretsConfigurationGroupSchemaResourceReferenceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ConfigurationValueWithoutSecretsConfigurationGroupSchemaResourceReferenceUnion
    item =>
      item,
    OpenDeploymentResourceReference item =>
      ConfigurationValueWithoutSecretsConfigurationGroupSchemaResourceReferenceUnionAsOpenDeploymentResourceReference(
        item,
      ),
    SecretDeploymentResourceReference item =>
      ConfigurationValueWithoutSecretsConfigurationGroupSchemaResourceReferenceUnionAsSecretDeploymentResourceReference(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ConfigurationValueWithoutSecretsConfigurationGroupSchemaResourceReferenceUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid ConfigurationValueWithoutSecretsConfigurationGroupSchemaResourceReferenceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['idType']) {
    'Open' =>
      ConfigurationValueWithoutSecretsConfigurationGroupSchemaResourceReferenceUnionAsOpenDeploymentResourceReference(
        OpenDeploymentResourceReference.fromMap(map),
      ),
    'Secret' =>
      ConfigurationValueWithoutSecretsConfigurationGroupSchemaResourceReferenceUnionAsSecretDeploymentResourceReference(
        SecretDeploymentResourceReference.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ConfigurationValueWithoutSecretsConfigurationGroupSchemaResourceReferenceUnion discriminator',
    ),
  };
}

final class const ConfigurationValueWithoutSecretsConfigurationGroupSchemaResourceReferenceUnionAsOpenDeploymentResourceReference(
  final OpenDeploymentResourceReference value,
) extends
    ConfigurationValueWithoutSecretsConfigurationGroupSchemaResourceReferenceUnion {
  @override
  Map<String, dynamic> toMap() => {'idType': 'Open', ...value.toMap()};
}

final class const ConfigurationValueWithoutSecretsConfigurationGroupSchemaResourceReferenceUnionAsSecretDeploymentResourceReference(
  final SecretDeploymentResourceReference value,
) extends
    ConfigurationValueWithoutSecretsConfigurationGroupSchemaResourceReferenceUnion {
  @override
  Map<String, dynamic> toMap() => {'idType': 'Secret', ...value.toMap()};
}
