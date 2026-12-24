import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connector_template_runtime_image_configuration_response.dart';
import 'akri_connector_template_runtime_stateful_set_configuration_response.dart';

/// AkriConnectorTemplateManagedConfiguration properties.
class const AkriConnectorTemplateManagedConfigurationResponse({
  /// The managed configuration settings.
  required final pulumi.Input<dynamic> managedConfigurationSettings,

  /// Runtime configuration types.
  /// Expected value is 'ManagedConfiguration'.
  required final pulumi.Input<String> runtimeConfigurationType,
}) {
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
sealed class AkriConnectorTemplateManagedConfigurationResponseManagedConfigurationSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['managedConfigurationType']) {
    'ImageConfiguration' =>
      AkriConnectorTemplateManagedConfigurationResponseManagedConfigurationSettingsUnionAsAkriConnectorTemplateRuntimeImageConfigurationResponse(
        AkriConnectorTemplateRuntimeImageConfigurationResponse.fromMap(map),
      ),
    'StatefulSetConfiguration' =>
      AkriConnectorTemplateManagedConfigurationResponseManagedConfigurationSettingsUnionAsAkriConnectorTemplateRuntimeStatefulSetConfigurationResponse(
        AkriConnectorTemplateRuntimeStatefulSetConfigurationResponse.fromMap(
          map,
        ),
      ),
    _ => throw FormatException(
      'Unknown AkriConnectorTemplateManagedConfigurationResponseManagedConfigurationSettingsUnion discriminator',
    ),
  };
}

final class const AkriConnectorTemplateManagedConfigurationResponseManagedConfigurationSettingsUnionAsAkriConnectorTemplateRuntimeImageConfigurationResponse(
  final AkriConnectorTemplateRuntimeImageConfigurationResponse value,
) extends
    AkriConnectorTemplateManagedConfigurationResponseManagedConfigurationSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'managedConfigurationType': 'ImageConfiguration',
    ...value.toMap(),
  };
}

final class const AkriConnectorTemplateManagedConfigurationResponseManagedConfigurationSettingsUnionAsAkriConnectorTemplateRuntimeStatefulSetConfigurationResponse(
  final AkriConnectorTemplateRuntimeStatefulSetConfigurationResponse value,
) extends
    AkriConnectorTemplateManagedConfigurationResponseManagedConfigurationSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'managedConfigurationType': 'StatefulSetConfiguration',
    ...value.toMap(),
  };
}
