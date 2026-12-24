import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connector_template_helm_advanced_configuration.dart';
import 'akri_connector_template_helm_container_registry.dart';
import 'akri_connector_template_helm_registry_endpoint_ref.dart';

/// AkriConnectorTemplateHelmConfiguration properties.
class const AkriConnectorTemplateHelmConfigurationSettings({
  /// Advanced configuration for the Helm chart.
  /// Install, upgrade, and uninstall options for the helm chart such as atomic, wait, timeout, `wait_for_jobs`, and `disable_hooks`.
  final pulumi.Input<AkriConnectorTemplateHelmAdvancedConfiguration?>?
  advancedConfiguration,

  /// The registry settings for the helm chart to be used.
  final pulumi.Input<dynamic>? registrySettings,

  /// The release name of the Helm chart.
  required final pulumi.Input<String> releaseName,

  /// The name of the repository
  required final pulumi.Input<String> repositoryName,

  /// A map of values to pass to the helm chart.
  final pulumi.Input<Map<String, String>?>? values,

  /// The version of the Helm chart.
  required final pulumi.Input<String> version,
}) {
  /// Typed view of [registrySettings].
  pulumi.Output<
    AkriConnectorTemplateHelmConfigurationSettingsRegistrySettingsUnion?
  >?
  get registrySettingsValue => switch (registrySettings) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        AkriConnectorTemplateHelmConfigurationSettingsRegistrySettingsUnion?
      >(
        input,
        (value) => value == null
            ? null
            : AkriConnectorTemplateHelmConfigurationSettingsRegistrySettingsUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorTemplateHelmAdvancedConfiguration,
            Map<String, dynamic>
          >(advancedConfiguration, (value) => value.toMap()),
      'registrySettings': ?registrySettings,
      'releaseName': releaseName,
      'repositoryName': repositoryName,
      'values': ?values,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedConfiguration: pulumi.decodeOptionalObjectInput(
        map['advancedConfiguration'],
        AkriConnectorTemplateHelmAdvancedConfiguration.fromMap,
      ),
      registrySettings: pulumi.decodeOptionalInput(
        map['registrySettings'],
        (value) => value,
      ),
      releaseName: pulumi.decodeInput(map['releaseName'], pulumi.decodeString),
      repositoryName: pulumi.decodeInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'registrySettingsType' wire property.
sealed class AkriConnectorTemplateHelmConfigurationSettingsRegistrySettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AkriConnectorTemplateHelmConfigurationSettingsRegistrySettingsUnion item =>
      item,
    AkriConnectorTemplateHelmContainerRegistry item =>
      AkriConnectorTemplateHelmConfigurationSettingsRegistrySettingsUnionAsAkriConnectorTemplateHelmContainerRegistry(
        item,
      ),
    AkriConnectorTemplateHelmRegistryEndpointRef item =>
      AkriConnectorTemplateHelmConfigurationSettingsRegistrySettingsUnionAsAkriConnectorTemplateHelmRegistryEndpointRef(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AkriConnectorTemplateHelmConfigurationSettingsRegistrySettingsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid AkriConnectorTemplateHelmConfigurationSettingsRegistrySettingsUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['registrySettingsType']) {
    'ContainerRegistry' =>
      AkriConnectorTemplateHelmConfigurationSettingsRegistrySettingsUnionAsAkriConnectorTemplateHelmContainerRegistry(
        AkriConnectorTemplateHelmContainerRegistry.fromMap(map),
      ),
    'RegistryEndpointRef' =>
      AkriConnectorTemplateHelmConfigurationSettingsRegistrySettingsUnionAsAkriConnectorTemplateHelmRegistryEndpointRef(
        AkriConnectorTemplateHelmRegistryEndpointRef.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AkriConnectorTemplateHelmConfigurationSettingsRegistrySettingsUnion discriminator',
    ),
  };
}

final class const AkriConnectorTemplateHelmConfigurationSettingsRegistrySettingsUnionAsAkriConnectorTemplateHelmContainerRegistry(
  final AkriConnectorTemplateHelmContainerRegistry value,
) extends AkriConnectorTemplateHelmConfigurationSettingsRegistrySettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'registrySettingsType': 'ContainerRegistry',
    ...value.toMap(),
  };
}

final class const AkriConnectorTemplateHelmConfigurationSettingsRegistrySettingsUnionAsAkriConnectorTemplateHelmRegistryEndpointRef(
  final AkriConnectorTemplateHelmRegistryEndpointRef value,
) extends AkriConnectorTemplateHelmConfigurationSettingsRegistrySettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'registrySettingsType': 'RegistryEndpointRef',
    ...value.toMap(),
  };
}
