import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connector_template_runtime_image_configuration.dart';
import 'akri_connector_template_runtime_stateful_set_configuration.dart';

/// AkriConnectorTemplateManagedConfiguration properties.
class const AkriConnectorTemplateManagedConfiguration({
  /// The managed configuration settings.
  required final pulumi.Input<dynamic> managedConfigurationSettings,

  /// Runtime configuration types.
  /// Expected value is 'ManagedConfiguration'.
  required final pulumi.Input<String> runtimeConfigurationType,
}) {
  /// Typed view of [managedConfigurationSettings].
  pulumi.Output<
    AkriConnectorTemplateManagedConfigurationManagedConfigurationSettingsUnion
  >
  get managedConfigurationSettingsValue =>
      pulumi.decodeUnionInput<
        AkriConnectorTemplateManagedConfigurationManagedConfigurationSettingsUnion
      >(
        managedConfigurationSettings,
        AkriConnectorTemplateManagedConfigurationManagedConfigurationSettingsUnion
            .fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedConfigurationSettings': managedConfigurationSettings,
      'runtimeConfigurationType': runtimeConfigurationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedConfigurationSettings: pulumi.decodeInput(
        map['managedConfigurationSettings'],
        (value) => value,
      ),
      runtimeConfigurationType: pulumi.decodeInput(
        map['runtimeConfigurationType'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'managedConfigurationType' wire property.
sealed class AkriConnectorTemplateManagedConfigurationManagedConfigurationSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AkriConnectorTemplateManagedConfigurationManagedConfigurationSettingsUnion
    item =>
      item,
    AkriConnectorTemplateRuntimeImageConfiguration item =>
      AkriConnectorTemplateManagedConfigurationManagedConfigurationSettingsUnionAsAkriConnectorTemplateRuntimeImageConfiguration(
        item,
      ),
    AkriConnectorTemplateRuntimeStatefulSetConfiguration item =>
      AkriConnectorTemplateManagedConfigurationManagedConfigurationSettingsUnionAsAkriConnectorTemplateRuntimeStatefulSetConfiguration(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AkriConnectorTemplateManagedConfigurationManagedConfigurationSettingsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid AkriConnectorTemplateManagedConfigurationManagedConfigurationSettingsUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['managedConfigurationType']) {
    'ImageConfiguration' =>
      AkriConnectorTemplateManagedConfigurationManagedConfigurationSettingsUnionAsAkriConnectorTemplateRuntimeImageConfiguration(
        AkriConnectorTemplateRuntimeImageConfiguration.fromMap(map),
      ),
    'StatefulSetConfiguration' =>
      AkriConnectorTemplateManagedConfigurationManagedConfigurationSettingsUnionAsAkriConnectorTemplateRuntimeStatefulSetConfiguration(
        AkriConnectorTemplateRuntimeStatefulSetConfiguration.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AkriConnectorTemplateManagedConfigurationManagedConfigurationSettingsUnion discriminator',
    ),
  };
}

final class const AkriConnectorTemplateManagedConfigurationManagedConfigurationSettingsUnionAsAkriConnectorTemplateRuntimeImageConfiguration(
  final AkriConnectorTemplateRuntimeImageConfiguration value,
) extends
    AkriConnectorTemplateManagedConfigurationManagedConfigurationSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'managedConfigurationType': 'ImageConfiguration',
    ...value.toMap(),
  };
}

final class const AkriConnectorTemplateManagedConfigurationManagedConfigurationSettingsUnionAsAkriConnectorTemplateRuntimeStatefulSetConfiguration(
  final AkriConnectorTemplateRuntimeStatefulSetConfiguration value,
) extends
    AkriConnectorTemplateManagedConfigurationManagedConfigurationSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'managedConfigurationType': 'StatefulSetConfiguration',
    ...value.toMap(),
  };
}
