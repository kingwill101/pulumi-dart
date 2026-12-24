import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connector_template_aio_metadata.dart';
import 'akri_connector_template_device_inbound_endpoint_type.dart';
import 'akri_connector_template_diagnostics.dart';
import 'akri_connector_template_helm_configuration.dart';
import 'akri_connector_template_managed_configuration.dart';
import 'akri_connectors_mqtt_connection_configuration.dart';

/// AkriConnectorTemplate properties.
class const AkriConnectorTemplateProperties({
  /// Metadata about AIO.
  final pulumi.Input<AkriConnectorTemplateAioMetadata?>? aioMetadata,

  /// Device inbound endpoint types.
  required final pulumi.Input<
    List<AkriConnectorTemplateDeviceInboundEndpointType>
  >
  deviceInboundEndpointTypes,

  /// Diagnostics settings for the Connector template.
  final pulumi.Input<AkriConnectorTemplateDiagnostics?>? diagnostics,

  /// Mqtt connection configuration settings.
  final pulumi.Input<AkriConnectorsMqttConnectionConfiguration?>?
  mqttConnectionConfiguration,

  /// The runtime configuration for the Connector template.
  required final pulumi.Input<dynamic> runtimeConfiguration,
}) {
  /// Typed view of [runtimeConfiguration].
  pulumi.Output<AkriConnectorTemplatePropertiesRuntimeConfigurationUnion>
  get runtimeConfigurationValue =>
      pulumi.decodeUnionInput<
        AkriConnectorTemplatePropertiesRuntimeConfigurationUnion
      >(
        runtimeConfiguration,
        AkriConnectorTemplatePropertiesRuntimeConfigurationUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aioMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorTemplateAioMetadata,
            Map<String, dynamic>
          >(aioMetadata, (value) => value.toMap()),
      'deviceInboundEndpointTypes':
          pulumi.Input.mapInputValue<
            List<AkriConnectorTemplateDeviceInboundEndpointType>,
            List<Map<String, dynamic>>
          >(
            deviceInboundEndpointTypes,
            (value) =>
                pulumi.Input.encodeList<
                  AkriConnectorTemplateDeviceInboundEndpointType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'diagnostics':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorTemplateDiagnostics,
            Map<String, dynamic>
          >(diagnostics, (value) => value.toMap()),
      'mqttConnectionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorsMqttConnectionConfiguration,
            Map<String, dynamic>
          >(mqttConnectionConfiguration, (value) => value.toMap()),
      'runtimeConfiguration': runtimeConfiguration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aioMetadata: pulumi.decodeOptionalObjectInput(
        map['aioMetadata'],
        AkriConnectorTemplateAioMetadata.fromMap,
      ),
      deviceInboundEndpointTypes: pulumi.decodeInput(
        map['deviceInboundEndpointTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          AkriConnectorTemplateDeviceInboundEndpointType.fromMap,
        ),
      ),
      diagnostics: pulumi.decodeOptionalObjectInput(
        map['diagnostics'],
        AkriConnectorTemplateDiagnostics.fromMap,
      ),
      mqttConnectionConfiguration: pulumi.decodeOptionalObjectInput(
        map['mqttConnectionConfiguration'],
        AkriConnectorsMqttConnectionConfiguration.fromMap,
      ),
      runtimeConfiguration: pulumi.decodeInput(
        map['runtimeConfiguration'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'runtimeConfigurationType' wire property.
sealed class AkriConnectorTemplatePropertiesRuntimeConfigurationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AkriConnectorTemplatePropertiesRuntimeConfigurationUnion item => item,
    AkriConnectorTemplateHelmConfiguration item =>
      AkriConnectorTemplatePropertiesRuntimeConfigurationUnionAsAkriConnectorTemplateHelmConfiguration(
        item,
      ),
    AkriConnectorTemplateManagedConfiguration item =>
      AkriConnectorTemplatePropertiesRuntimeConfigurationUnionAsAkriConnectorTemplateManagedConfiguration(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AkriConnectorTemplatePropertiesRuntimeConfigurationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AkriConnectorTemplatePropertiesRuntimeConfigurationUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['runtimeConfigurationType']) {
    'HelmConfiguration' =>
      AkriConnectorTemplatePropertiesRuntimeConfigurationUnionAsAkriConnectorTemplateHelmConfiguration(
        AkriConnectorTemplateHelmConfiguration.fromMap(map),
      ),
    'ManagedConfiguration' =>
      AkriConnectorTemplatePropertiesRuntimeConfigurationUnionAsAkriConnectorTemplateManagedConfiguration(
        AkriConnectorTemplateManagedConfiguration.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AkriConnectorTemplatePropertiesRuntimeConfigurationUnion discriminator',
    ),
  };
}

final class const AkriConnectorTemplatePropertiesRuntimeConfigurationUnionAsAkriConnectorTemplateHelmConfiguration(
  final AkriConnectorTemplateHelmConfiguration value,
) extends AkriConnectorTemplatePropertiesRuntimeConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'runtimeConfigurationType': 'HelmConfiguration',
    ...value.toMap(),
  };
}

final class const AkriConnectorTemplatePropertiesRuntimeConfigurationUnionAsAkriConnectorTemplateManagedConfiguration(
  final AkriConnectorTemplateManagedConfiguration value,
) extends AkriConnectorTemplatePropertiesRuntimeConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'runtimeConfigurationType': 'ManagedConfiguration',
    ...value.toMap(),
  };
}
