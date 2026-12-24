import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_value_with_secrets.dart';
import 'configuration_value_without_secrets.dart';

/// {@template pulumi_hybridnetwork_configuration_group_value_args_doc}
/// The set of arguments for ConfigurationGroupValue.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_configuration_group_value_args_doc}
class const ConfigurationGroupValueArgs({
  /// The name of the configuration group value.
  final pulumi.Input<String?>? configurationGroupValueName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Hybrid configuration group value properties.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  /// Typed view of [properties].
  pulumi.Output<ConfigurationGroupValueArgsPropertiesUnion?>?
  get propertiesValue => switch (properties) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ConfigurationGroupValueArgsPropertiesUnion?>(
        input,
        (value) => value == null
            ? null
            : ConfigurationGroupValueArgsPropertiesUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationGroupValueName': ?configurationGroupValueName,
      'location': ?location,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationGroupValueName: pulumi.decodeOptionalInput(
        map['configurationGroupValueName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'configurationType' wire property.
sealed class ConfigurationGroupValueArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ConfigurationGroupValueArgsPropertiesUnion item => item,
    ConfigurationValueWithoutSecrets item =>
      ConfigurationGroupValueArgsPropertiesUnionAsConfigurationValueWithoutSecrets(
        item,
      ),
    ConfigurationValueWithSecrets item =>
      ConfigurationGroupValueArgsPropertiesUnionAsConfigurationValueWithSecrets(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ConfigurationGroupValueArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ConfigurationGroupValueArgsPropertiesUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['configurationType']) {
    'Open' =>
      ConfigurationGroupValueArgsPropertiesUnionAsConfigurationValueWithoutSecrets(
        ConfigurationValueWithoutSecrets.fromMap(map),
      ),
    'Secret' =>
      ConfigurationGroupValueArgsPropertiesUnionAsConfigurationValueWithSecrets(
        ConfigurationValueWithSecrets.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ConfigurationGroupValueArgsPropertiesUnion discriminator',
    ),
  };
}

final class const ConfigurationGroupValueArgsPropertiesUnionAsConfigurationValueWithoutSecrets(
  final ConfigurationValueWithoutSecrets value,
) extends ConfigurationGroupValueArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'configurationType': 'Open',
    ...value.toMap(),
  };
}

final class const ConfigurationGroupValueArgsPropertiesUnionAsConfigurationValueWithSecrets(
  final ConfigurationValueWithSecrets value,
) extends ConfigurationGroupValueArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'configurationType': 'Secret',
    ...value.toMap(),
  };
}
