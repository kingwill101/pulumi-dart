import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_deployment_resource_reference.dart';
import 'secret_deployment_resource_reference.dart';

/// The ConfigurationValue with secrets.
class const ConfigurationValueWithSecrets({
  /// The configuration group schema resource reference.
  final pulumi.Input<dynamic>? configurationGroupSchemaResourceReference,

  /// The secret type which indicates if secret or not.
  /// Expected value is 'Secret'.
  required final pulumi.Input<String> configurationType,

  /// Name and value pairs that define the configuration value secrets. It can be a well formed escaped JSON string.
  final pulumi.Input<String?>? secretConfigurationValue,
}) {
  /// Typed view of [configurationGroupSchemaResourceReference].
  pulumi.Output<
    ConfigurationValueWithSecretsConfigurationGroupSchemaResourceReferenceUnion?
  >?
  get configurationGroupSchemaResourceReferenceValue =>
      switch (configurationGroupSchemaResourceReference) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<
            ConfigurationValueWithSecretsConfigurationGroupSchemaResourceReferenceUnion?
          >(
            input,
            (value) => value == null
                ? null
                : ConfigurationValueWithSecretsConfigurationGroupSchemaResourceReferenceUnion.fromValue(
                    value,
                  ),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationGroupSchemaResourceReference':
          ?configurationGroupSchemaResourceReference,
      'configurationType': configurationType,
      'secretConfigurationValue': ?secretConfigurationValue,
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
      secretConfigurationValue: pulumi.decodeOptionalInput(
        map['secretConfigurationValue'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'idType' wire property.
sealed class ConfigurationValueWithSecretsConfigurationGroupSchemaResourceReferenceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ConfigurationValueWithSecretsConfigurationGroupSchemaResourceReferenceUnion
    item =>
      item,
    OpenDeploymentResourceReference item =>
      ConfigurationValueWithSecretsConfigurationGroupSchemaResourceReferenceUnionAsOpenDeploymentResourceReference(
        item,
      ),
    SecretDeploymentResourceReference item =>
      ConfigurationValueWithSecretsConfigurationGroupSchemaResourceReferenceUnionAsSecretDeploymentResourceReference(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ConfigurationValueWithSecretsConfigurationGroupSchemaResourceReferenceUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid ConfigurationValueWithSecretsConfigurationGroupSchemaResourceReferenceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['idType']) {
    'Open' =>
      ConfigurationValueWithSecretsConfigurationGroupSchemaResourceReferenceUnionAsOpenDeploymentResourceReference(
        OpenDeploymentResourceReference.fromMap(map),
      ),
    'Secret' =>
      ConfigurationValueWithSecretsConfigurationGroupSchemaResourceReferenceUnionAsSecretDeploymentResourceReference(
        SecretDeploymentResourceReference.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ConfigurationValueWithSecretsConfigurationGroupSchemaResourceReferenceUnion discriminator',
    ),
  };
}

final class const ConfigurationValueWithSecretsConfigurationGroupSchemaResourceReferenceUnionAsOpenDeploymentResourceReference(
  final OpenDeploymentResourceReference value,
) extends
    ConfigurationValueWithSecretsConfigurationGroupSchemaResourceReferenceUnion {
  @override
  Map<String, dynamic> toMap() => {'idType': 'Open', ...value.toMap()};
}

final class const ConfigurationValueWithSecretsConfigurationGroupSchemaResourceReferenceUnionAsSecretDeploymentResourceReference(
  final SecretDeploymentResourceReference value,
) extends
    ConfigurationValueWithSecretsConfigurationGroupSchemaResourceReferenceUnion {
  @override
  Map<String, dynamic> toMap() => {'idType': 'Secret', ...value.toMap()};
}
